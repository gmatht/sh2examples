#![allow(non_upper_case_globals)]
use std::sync::Mutex;
use std::cell::{Cell, RefCell};


static __SH_STDIN: Mutex<Option<Box<dyn std::io::Read + Send>>> = Mutex::new(None);
static __SH_STDIN_PATH: Mutex<Option<std::path::PathBuf>> = Mutex::new(None);

static __SH_RET: Mutex<String> = Mutex::new(String::new());

thread_local! {
static __SH_RC: Cell<i32> = Cell::new(0);
static __SHV_TTY_DEV: RefCell<String> = const { RefCell::new(String::new()) };
static __SHV_dev: RefCell<String> = const { RefCell::new(String::new()) };
static __SHV_tmp_stderr: RefCell<String> = const { RefCell::new(String::new()) };
static __SHV_tmp_stdout: RefCell<String> = const { RefCell::new(String::new()) };
}

fn __sh_q(s: &str) -> String { format!("'{}'", s.replace('\'', "'\\''")) }

fn __sh_wq(ws: &[&str]) -> String {
    ws.iter().map(|w| __sh_q(w)).collect::<Vec<_>>().join(" ")
}

fn __sh_exec_child(mut c: std::process::Command, input: Option<&[u8]>) -> i32 {
    use std::io::{Read, Write};
    use std::process::Stdio;
    let path = __SH_STDIN_PATH.lock().unwrap().clone();
    let mut data = input.map(<[u8]>::to_vec);
    if data.is_none() && path.is_none() {
        data = __SH_STDIN.lock().unwrap().take().map(|r| r.bytes().map_while(Result::ok).collect());
    }
    let _ = std::io::stdout().flush();
    if let (None, Some(p)) = (&data, &path) { if let Ok(f) = std::fs::File::open(p) { c.stdin(Stdio::from(f)); } }
    if data.is_some() { c.stdin(Stdio::piped()); }
    let Ok(mut ch) = c.spawn() else { return 1 };
    if let (Some(d), Some(mut si)) = (&data, ch.stdin.take()) { let _ = si.write_all(d); }
    ch.wait().map_or(1, |s| s.code().unwrap_or(1))
}

fn __sh_spawn(cmd: &str, input: Option<&[u8]>) -> i32 {
    let mut c = std::process::Command::new("bash");
    c.args(["-c", cmd]);
    __sh_exec_child(c, input)
}

fn __sh_split_words(s: &str) -> Vec<String> {
    s.split(|c: char| c == ' ' || c == '\t' || c == '\n').filter(|w| !w.is_empty()).map(str::to_string).collect()
}

fn __sh_glob(pat: &str) -> Vec<String> {
    fn gm(p: &[u8], t: &[u8]) -> bool { if p.is_empty() { return t.is_empty(); } match p[0] { b'*' => (0..=t.len()).any(|i| gm(&p[1..], &t[i..])), b'?' => !t.is_empty() && gm(&p[1..], &t[1..]), c => !t.is_empty() && t[0] == c && gm(&p[1..], &t[1..]) } }
    let (d, b) = match pat.rfind('/') { Some(i) => (&pat[..=i], &pat[i + 1..]), None => ("", pat) };
    let mut h: Vec<String> = std::fs::read_dir(if d.is_empty() { "." } else { d }).map(|r| r.flatten().filter_map(|e| { let n = e.file_name().to_string_lossy().into_owned(); ((!n.starts_with('.') || b.starts_with('.')) && gm(b.as_bytes(), n.as_bytes())).then(|| format!("{}{}", d, n)) }).collect()).unwrap_or_default();
    if h.is_empty() { return vec![pat.to_string()]; } h.sort(); h.dedup(); h
}

fn __sh_access(p: &str, want: u32) -> bool { let __sh_gid = std::fs::read_to_string("/proc/self/status").ok().and_then(|s| s.lines().find(|l| l.starts_with("Gid:"))
    .and_then(|l| l.split_whitespace().nth(1)).and_then(|v| v.parse().ok())).unwrap_or(0); let __sh_uid = std::fs::read_to_string("/proc/self/status").ok().and_then(|s| s.lines().find(|l| l.starts_with("Uid:"))
    .and_then(|l| l.split_whitespace().nth(1)).and_then(|v| v.parse().ok())).unwrap_or(0);
    use std::os::unix::fs::MetadataExt;
    let Ok(md) = std::fs::metadata(p) else { return false };
    if __sh_uid == 0 {
        return want & 1 == 0 || md.mode() & 0o111 != 0;
    }
    let mode = md.mode();
    let bits = if md.uid() == __sh_uid {
        (mode >> 6) & 7
    } else if md.gid() == __sh_gid {
        (mode >> 3) & 7
    } else {
        mode & 7
    };
    bits & want != 0
}

fn __sh_catf(argv: &[String]) -> Option<String> {
    let mut out = String::new();
    for p in argv {
        match std::fs::read(p) {
            Ok(d) => out.push_str(&String::from_utf8_lossy(&d)),
            Err(_) => return None,
        }
    }
    while out.ends_with('\n') { out.pop(); }
    Some(out)
}

fn __sh_mktemp(tmpl: &str) -> String {
    let t = if tmpl.is_empty() { format!("{}/tmp.XXXXXX", std::env::temp_dir().display()) } else { tmpl.into() };
    let b = t.trim_end_matches('X'); let n = t.len() - b.len();
    for i in 0..100000u64 { let s = format!("{}{:0w$x}", b, (std::process::id() as u64 + i * 0x9E37) & ((1u64 << (4 * n.min(16))) - 1), w = n);
        if (std::fs::File::create_new(&s).map(|_| ())).is_ok() { return s; } }
    String::new()
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    shv!(__SHV_TTY_DEV, |v| *v.borrow_mut() = "".to_string());
    for dev in ["/dev/pts/2", "/dev/pts/3", "/dev/pts/4"] {
        shv!(__SHV_dev, |v| *v.borrow_mut() = dev.to_string());
        if __sh_access(&dev, 4) {
            shv!(__SHV_TTY_DEV, |v| *v.borrow_mut() = dev.to_string());
            break;
        } else {
        }
    }
    if shv!(__SHV_TTY_DEV, |v| v.borrow().clone()) == "" {
        let __sh_items1 = __sh_glob("/dev/pts/*");
        let mut __sh_index2: usize = 0;
        loop {
        if !(__sh_index2 < __sh_items1.len()) { break; }
            shv!(__SHV_dev, |v| *v.borrow_mut() = __sh_items1[__sh_index2].clone());
            if __sh_access(&shv!(__SHV_dev, |v| v.borrow().clone()), 4) {
                shv!(__SHV_TTY_DEV, |v| *v.borrow_mut() = shv!(__SHV_dev, |v| v.borrow().clone()));
                break;
            } else {
            }
        __sh_index2 += 1;
        }
    } else {
    }
    println!("Using terminal device: {}", { let __sh_value = shv!(__SHV_TTY_DEV, |v| v.borrow().clone()); if __sh_value.is_empty() { "NONE".to_string() } else { __sh_value.to_string() } });
    println!();
    print!("============================================================\n");
    print!(" SECTION 1: tty (default) — with a real terminal\n");
    print!("============================================================\n");
    if shv!(__SHV_TTY_DEV, |v| v.borrow().clone()) != "" {
        {
            let __oldin = __SH_STDIN.lock().unwrap().take();
            let __oldinp = __SH_STDIN_PATH.lock().unwrap().take();
            *__SH_STDIN.lock().unwrap() = Some(Box::new(std::fs::File::open(&shv!(__SHV_TTY_DEV, |v| v.borrow().clone())).unwrap_or_else(|_| { let f = std::fs::File::open("/dev/null").unwrap(); f })));
            *__SH_STDIN_PATH.lock().unwrap() = Some(std::path::PathBuf::from(&shv!(__SHV_TTY_DEV, |v| v.borrow().clone())));
            __sh_fn_capture("01-default-terminal".to_string(), &["tty".to_string()]);
            *__SH_STDIN.lock().unwrap() = __oldin;
            *__SH_STDIN_PATH.lock().unwrap() = __oldinp;
        }
    } else {
        print!("  (skipped — no terminal device available)\n");
        println!();
    }
    print!("============================================================\n");
    print!(" SECTION 2: tty (default) — stdin from /dev/null\n");
    print!("============================================================\n");
    {
        let __oldin = __SH_STDIN.lock().unwrap().take();
        let __oldinp = __SH_STDIN_PATH.lock().unwrap().take();
        *__SH_STDIN.lock().unwrap() = Some(Box::new(std::fs::File::open("/dev/null").unwrap_or_else(|_| { let f = std::fs::File::open("/dev/null").unwrap(); f })));
        *__SH_STDIN_PATH.lock().unwrap() = Some(std::path::PathBuf::from("/dev/null"));
        __sh_fn_capture("02-not-a-tty".to_string(), &["tty".to_string()]);
        *__SH_STDIN.lock().unwrap() = __oldin;
        *__SH_STDIN_PATH.lock().unwrap() = __oldinp;
    }
    print!("============================================================\n");
    print!(" SECTION 3: tty (default) — piped input\n");
    print!("============================================================\n");
    __sh_fn_capture("03-pipe-notty".to_string(), &["bash".to_string(), "-c".to_string(), "echo \"dummy\" | tty".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 4: tty -s — with a real terminal (silent)\n");
    print!("============================================================\n");
    if shv!(__SHV_TTY_DEV, |v| v.borrow().clone()) != "" {
        {
            let __oldin = __SH_STDIN.lock().unwrap().take();
            let __oldinp = __SH_STDIN_PATH.lock().unwrap().take();
            *__SH_STDIN.lock().unwrap() = Some(Box::new(std::fs::File::open(&shv!(__SHV_TTY_DEV, |v| v.borrow().clone())).unwrap_or_else(|_| { let f = std::fs::File::open("/dev/null").unwrap(); f })));
            *__SH_STDIN_PATH.lock().unwrap() = Some(std::path::PathBuf::from(&shv!(__SHV_TTY_DEV, |v| v.borrow().clone())));
            __sh_fn_capture("04-silent-terminal".to_string(), &["tty".to_string(), "-s".to_string()]);
            *__SH_STDIN.lock().unwrap() = __oldin;
            *__SH_STDIN_PATH.lock().unwrap() = __oldinp;
        }
    } else {
        print!("  (skipped — no terminal device available)\n");
        println!();
    }
    print!("============================================================\n");
    print!(" SECTION 5: tty -s — stdin from /dev/null (silent, not a tty)\n");
    print!("============================================================\n");
    {
        let __oldin = __SH_STDIN.lock().unwrap().take();
        let __oldinp = __SH_STDIN_PATH.lock().unwrap().take();
        *__SH_STDIN.lock().unwrap() = Some(Box::new(std::fs::File::open("/dev/null").unwrap_or_else(|_| { let f = std::fs::File::open("/dev/null").unwrap(); f })));
        *__SH_STDIN_PATH.lock().unwrap() = Some(std::path::PathBuf::from("/dev/null"));
        __sh_fn_capture("05-silent-notty".to_string(), &["tty".to_string(), "-s".to_string()]);
        *__SH_STDIN.lock().unwrap() = __oldin;
        *__SH_STDIN_PATH.lock().unwrap() = __oldinp;
    }
    print!("============================================================\n");
    print!(" SECTION 6: tty -s — piped input (silent, not a tty)\n");
    print!("============================================================\n");
    __sh_fn_capture("06-silent-pipe".to_string(), &["bash".to_string(), "-c".to_string(), "echo \"dummy\" | tty -s".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 7: tty --silent — long form, with a real terminal\n");
    print!("============================================================\n");
    if shv!(__SHV_TTY_DEV, |v| v.borrow().clone()) != "" {
        {
            let __oldin = __SH_STDIN.lock().unwrap().take();
            let __oldinp = __SH_STDIN_PATH.lock().unwrap().take();
            *__SH_STDIN.lock().unwrap() = Some(Box::new(std::fs::File::open(&shv!(__SHV_TTY_DEV, |v| v.borrow().clone())).unwrap_or_else(|_| { let f = std::fs::File::open("/dev/null").unwrap(); f })));
            *__SH_STDIN_PATH.lock().unwrap() = Some(std::path::PathBuf::from(&shv!(__SHV_TTY_DEV, |v| v.borrow().clone())));
            __sh_fn_capture("07-long-silent".to_string(), &["tty".to_string(), "--silent".to_string()]);
            *__SH_STDIN.lock().unwrap() = __oldin;
            *__SH_STDIN_PATH.lock().unwrap() = __oldinp;
        }
    } else {
        print!("  (skipped — no terminal device available)\n");
        println!();
    }
    print!("============================================================\n");
    print!(" SECTION 8: tty --quiet — long form, with a real terminal\n");
    print!("============================================================\n");
    if shv!(__SHV_TTY_DEV, |v| v.borrow().clone()) != "" {
        {
            let __oldin = __SH_STDIN.lock().unwrap().take();
            let __oldinp = __SH_STDIN_PATH.lock().unwrap().take();
            *__SH_STDIN.lock().unwrap() = Some(Box::new(std::fs::File::open(&shv!(__SHV_TTY_DEV, |v| v.borrow().clone())).unwrap_or_else(|_| { let f = std::fs::File::open("/dev/null").unwrap(); f })));
            *__SH_STDIN_PATH.lock().unwrap() = Some(std::path::PathBuf::from(&shv!(__SHV_TTY_DEV, |v| v.borrow().clone())));
            __sh_fn_capture("08-long-quiet".to_string(), &["tty".to_string(), "--quiet".to_string()]);
            *__SH_STDIN.lock().unwrap() = __oldin;
            *__SH_STDIN_PATH.lock().unwrap() = __oldinp;
        }
    } else {
        print!("  (skipped — no terminal device available)\n");
        println!();
    }
    print!("============================================================\n");
    print!(" SECTION 9: tty --silent — stdin from /dev/null (not a tty)\n");
    print!("============================================================\n");
    {
        let __oldin = __SH_STDIN.lock().unwrap().take();
        let __oldinp = __SH_STDIN_PATH.lock().unwrap().take();
        *__SH_STDIN.lock().unwrap() = Some(Box::new(std::fs::File::open("/dev/null").unwrap_or_else(|_| { let f = std::fs::File::open("/dev/null").unwrap(); f })));
        *__SH_STDIN_PATH.lock().unwrap() = Some(std::path::PathBuf::from("/dev/null"));
        __sh_fn_capture("09-long-silent-notty".to_string(), &["tty".to_string(), "--silent".to_string()]);
        *__SH_STDIN.lock().unwrap() = __oldin;
        *__SH_STDIN_PATH.lock().unwrap() = __oldinp;
    }
    print!("============================================================\n");
    print!(" SECTION 10: tty --quiet — stdin from /dev/null (not a tty)\n");
    print!("============================================================\n");
    {
        let __oldin = __SH_STDIN.lock().unwrap().take();
        let __oldinp = __SH_STDIN_PATH.lock().unwrap().take();
        *__SH_STDIN.lock().unwrap() = Some(Box::new(std::fs::File::open("/dev/null").unwrap_or_else(|_| { let f = std::fs::File::open("/dev/null").unwrap(); f })));
        *__SH_STDIN_PATH.lock().unwrap() = Some(std::path::PathBuf::from("/dev/null"));
        __sh_fn_capture("10-long-quiet-notty".to_string(), &["tty".to_string(), "--quiet".to_string()]);
        *__SH_STDIN.lock().unwrap() = __oldin;
        *__SH_STDIN_PATH.lock().unwrap() = __oldinp;
    }
    print!("============================================================\n");
    print!(" SECTION 11: tty (default) — inheriting stdin from the script\n");
    print!("============================================================\n");
    __sh_fn_capture("11-inherited".to_string(), &["tty".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 12: tty -s — inheriting stdin from the script\n");
    print!("============================================================\n");
    __sh_fn_capture("12-inherited-silent".to_string(), &["tty".to_string(), "-s".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 13: tty -s -s — repeated silent flag\n");
    print!("============================================================\n");
    if shv!(__SHV_TTY_DEV, |v| v.borrow().clone()) != "" {
        {
            let __oldin = __SH_STDIN.lock().unwrap().take();
            let __oldinp = __SH_STDIN_PATH.lock().unwrap().take();
            *__SH_STDIN.lock().unwrap() = Some(Box::new(std::fs::File::open(&shv!(__SHV_TTY_DEV, |v| v.borrow().clone())).unwrap_or_else(|_| { let f = std::fs::File::open("/dev/null").unwrap(); f })));
            *__SH_STDIN_PATH.lock().unwrap() = Some(std::path::PathBuf::from(&shv!(__SHV_TTY_DEV, |v| v.borrow().clone())));
            __sh_fn_capture("13-double-silent".to_string(), &["tty".to_string(), "-s".to_string(), "-s".to_string()]);
            *__SH_STDIN.lock().unwrap() = __oldin;
            *__SH_STDIN_PATH.lock().unwrap() = __oldinp;
        }
    } else {
        print!("  (skipped — no terminal device available)\n");
        println!();
    }
    println!();
    print!("All tty demo sections completed.\n");
    std::process::ExitCode::SUCCESS
}

#[allow(dead_code)]
fn __sh_fn_capture(p0: String, __rest: &[String]) {
    let __sh_loc_tmp_stderr: std::cell::RefCell<Option<String>> = std::cell::RefCell::new(None);
    let __sh_loc_tmp_stdout: std::cell::RefCell<Option<String>> = std::cell::RefCell::new(None);
    let label = p0.clone();
        if __sh_loc_tmp_stdout.borrow().is_none() { *__sh_loc_tmp_stdout.borrow_mut() = Some(shv!(__SHV_tmp_stdout, |v| v.borrow().clone())); }
        if __sh_loc_tmp_stderr.borrow().is_none() { *__sh_loc_tmp_stderr.borrow_mut() = Some(shv!(__SHV_tmp_stderr, |v| v.borrow().clone())); }
    shv!(__SHV_tmp_stdout, |v| *v.borrow_mut() = { let __sh_ch = __sh_mktemp("/tmp/tty_demo_stdout_XXXXXX"); let _ = if __sh_ch.is_empty() { 1 } else { 0 }; __sh_ch });
    shv!(__SHV_tmp_stderr, |v| *v.borrow_mut() = { let __sh_ch = __sh_mktemp("/tmp/tty_demo_stderr_XXXXXX"); let _ = if __sh_ch.is_empty() { 1 } else { 0 }; __sh_ch });
    let ec = (__sh_split_words(&(__sh_spawn(&format!("{} 2> {}", format!("{} > {}", __sh_wq(&__rest.to_vec().iter().map(String::as_str).collect::<Vec<_>>()), __sh_q(&shv!(__SHV_tmp_stdout, |v| v.borrow().clone()))), __sh_q(&shv!(__SHV_tmp_stderr, |v| v.borrow().clone()))),None)).to_string())).join(" ");
    let so = { let __sh_ch = __sh_catf(&vec![shv!(__SHV_tmp_stdout, |v| v.borrow().clone())]); let _ = if __sh_ch.is_some() { 0 } else { 1 }; __sh_ch.unwrap_or_default() };
    let se = { let __sh_ch = __sh_catf(&vec![shv!(__SHV_tmp_stderr, |v| v.borrow().clone())]); let _ = if __sh_ch.is_some() { 0 } else { 1 }; __sh_ch.unwrap_or_default() };
    {
        let mut __sh_status: i32 = 0;
        let err_text = |__e: &std::io::Error| -> String { match __e.kind() {
            std::io::ErrorKind::NotFound => "No such file or directory".into(),
            std::io::ErrorKind::PermissionDenied => "Permission denied".into(),
            std::io::ErrorKind::AlreadyExists => "File exists".into(),
            std::io::ErrorKind::IsADirectory => "Is a directory".into(),
            std::io::ErrorKind::NotADirectory => "Not a directory".into(),
            _ => __e.to_string() } };
        for __sh_path in &vec![shv!(__SHV_tmp_stdout, |v| v.borrow().clone()), shv!(__SHV_tmp_stderr, |v| v.borrow().clone())] {
            match std::fs::symlink_metadata(__sh_path) {
                Ok(__sh_mapped) => {
            if __sh_mapped.is_dir() {
                eprintln!("rm: cannot remove '{}': Is a directory", __sh_path);
                __sh_status = 1;
                continue;
            }
            let __sh_res = std::fs::remove_file(__sh_path);
                    if let Err(__sh_err) = __sh_res {
                        if __sh_err.kind() == std::io::ErrorKind::NotFound { /* -f: a missing path is not an error */ } else {
                            eprintln!("rm: cannot remove '{}': {}", __sh_path, err_text(&__sh_err));
                            __sh_status = 1;
                        }
                    }
                }
                Err(__sh_err) => {
                        if __sh_err.kind() == std::io::ErrorKind::NotFound { /* -f: a missing path is not an error */ } else {
                            eprintln!("rm: cannot remove '{}': {}", __sh_path, err_text(&__sh_err));
                            __sh_status = 1;
                        }
                }
            }
        }
            }
    println!("--- [{}] ---", label);
    println!("  cmd     : {}", __rest.to_vec().join(" "));
    println!("  exitcode: {}", ec);
        if so.clone() != "" {
        println!("  stdout  : {}", so);
            } else {
        println!("{}", "  stdout  : (empty)");
            }
    if se.clone() != "" {
        println!("  stderr  : {}", se);
            } else {
            }
    println!("{}", "");
    let __sh_value = ec.clone(); *__SH_RET.lock().unwrap() = __sh_value.clone(); __SH_RC.set((match (&__sh_value).trim().parse::<i64>() { Ok(n) => (n & 0xff) as i32, Err(_) => 255 }));
    if let Some(__sh_loc) = __sh_loc_tmp_stderr.take() { shv!(__SHV_tmp_stderr, |v| *v.borrow_mut() = __sh_loc); }
    if let Some(__sh_loc) = __sh_loc_tmp_stdout.take() { shv!(__SHV_tmp_stdout, |v| *v.borrow_mut() = __sh_loc); }
    return;
}
