#![allow(non_upper_case_globals)]
use std::sync::{atomic::{AtomicBool, Ordering}, Mutex};
use std::cell::{Cell, RefCell};


static __SH_OUT: Mutex<Option<Vec<u8>>> = Mutex::new(None);

static __SH_ARITH_WORD_FAIL: AtomicBool = AtomicBool::new(false);
static __SH_RET: Mutex<String> = Mutex::new(String::new());

thread_local! {
static __SH_RC: Cell<i32> = Cell::new(0);
static __SHV_arg: RefCell<String> = const { RefCell::new(String::new()) };
static __SHV_cmd: RefCell<Vec<String>> = const { RefCell::new(Vec::new()) };
static __SHV_stdout: RefCell<String> = const { RefCell::new(String::new()) };
}

fn __sh_q(s: &str) -> String { format!("'{}'", s.replace('\'', "'\\''")) }

fn __sh_wq(ws: &[&str]) -> String {
    ws.iter().map(|w| __sh_q(w)).collect::<Vec<_>>().join(" ")
}

fn __sh_atoi(s: &str) -> i64 {
    let t = s.trim();
    if let Some(h) = t.strip_prefix("0x").or_else(|| t.strip_prefix("0X")) {
        return i64::from_str_radix(h, 16).unwrap_or(0);
    }
    t.parse::<i64>().unwrap_or(0)
}

fn __sh_print_words(ws: &[Vec<String>], nl: bool) {
    if __SH_ARITH_WORD_FAIL.swap(false, Ordering::Relaxed) { return; }
    let mut s = ws.iter().flatten().map(String::as_str).collect::<Vec<_>>().join(" ");
    if nl { s.push('\n'); }
    __sh_sink(s.as_bytes());
}

fn __sh_exec_child(mut c: std::process::Command, input: Option<&[u8]>) -> (Vec<u8>, i32) {
    use std::io::Write;
    use std::process::Stdio;
    if __SH_OUT.lock().unwrap().is_some() { c.stdout(Stdio::piped()); } else { let _ = std::io::stdout().flush(); }
    if input.is_some() { c.stdin(Stdio::piped()); }
    let Ok(mut ch) = c.spawn() else { return (Vec::new(), 1) };
    if let (Some(d), Some(mut si)) = (input, ch.stdin.take()) { let _ = si.write_all(d); }
    ch.wait_with_output().map_or((Vec::new(), 1), |o| (o.stdout, o.status.code().unwrap_or(1)))
}

fn __sh_capture_rc(cmd: &str) -> (String, i32) {
    let mut c = std::process::Command::new("bash");
    c.args(["-c", cmd]).stdout(std::process::Stdio::piped());
    let (out, rc) = __sh_exec_child(c, None);
    (String::from_utf8_lossy(&out).trim_end_matches('\n').to_string(), rc)
}

fn __sh_spawn(cmd: &str, input: Option<&[u8]>) -> i32 {
    let mut c = std::process::Command::new("bash");
    c.args(["-c", cmd]);
    let (out, rc) = __sh_exec_child(c, input);
    __sh_sink(&out);
    rc
}

fn __sh_spawn_argv(argv: &[&str], input: Option<&[u8]>) -> i32 {
    if argv.is_empty() { return 0; }
    let mut c = std::process::Command::new(argv[0]);
    c.args(&argv[1..]);
    let (out, rc) = __sh_exec_child(c, input);
    __sh_sink(&out);
    rc
}

fn __sh_fnmatch(pat: &str, s: &str) -> bool {
    let pat = pat.split('\0').next().unwrap_or(pat);
    let p: Vec<char> = pat.chars().collect();
    let t: Vec<char> = s.chars().collect();
    fn m(p: &[char], t: &[char]) -> bool {
        if p.is_empty() { return t.is_empty(); }
        match p[0] {
            '*' => {
                for i in 0..=t.len() { if m(&p[1..], &t[i..]) { return true; } }
                false
            }
            '?' => !t.is_empty() && m(&p[1..], &t[1..]),
            c => !t.is_empty() && t[0] == c && m(&p[1..], &t[1..]),
        }
    }
    m(&p, &t)
}

fn __sh_regex(text: &str, pat: &str, flags: &str) -> Option<bool> {
    let pat = if flags.contains('i') { format!("(?i){pat}") } else { pat.to_string() };
    match regex::Regex::new(&pat) {
        Ok(re) => Some(re.is_match(text)),
        Err(_) => None,
    }
}

fn __sh_sink(b: &[u8]) {
    if let Some(o) = __SH_OUT.lock().unwrap().as_mut() { o.extend_from_slice(b); return; }
    let _ = std::io::Write::write_all(&mut std::io::stdout(), b);
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    try_("realpath (default, --physical) on a simple file".to_string(), &["realpath".to_string(), "/bin".to_string()]);
    try_("realpath on a two‑hop symlink chain: /usr/bin/vi → /etc/alternatives/vi → /usr/bin/vim.basic".to_string(), &["realpath".to_string(), "/usr/bin/vi".to_string()]);
    try_("realpath on a relative symlink: /usr/local/bin/pi".to_string(), &["realpath".to_string(), "/usr/local/bin/pi".to_string()]);
    try_("realpath on a regular file (no symlinks)".to_string(), &["realpath".to_string(), "/etc/hostname".to_string()]);
    try_("realpath on a directory with .. component".to_string(), &["realpath".to_string(), "/tmp/..".to_string()]);
    try_("--canonicalize-existing on an existing path".to_string(), &["realpath".to_string(), "--canonicalize-existing".to_string(), "/usr/bin/sh".to_string()]);
    { let __sh_buf = { try_("--canonicalize-existing on a path with a missing last component (should fail)".to_string(), &["realpath".to_string(), "--canonicalize-existing".to_string(), "/tmp/no_such_file_xyzzy".to_string()]); __SH_RET.lock().unwrap().trim() == "0" }; __SH_RC.set(if __sh_buf { 0 } else { 1 }); if !__sh_buf {
    }
    }
    try_("--canonicalize-missing on a path with a non‑existent leaf".to_string(), &["realpath".to_string(), "--canonicalize-missing".to_string(), "/tmp/no_such_file_xyzzy".to_string()]);
    try_("--canonicalize-missing on a completely imaginary path".to_string(), &["realpath".to_string(), "--canonicalize-missing".to_string(), "/nonexistent/deeply/missing/file".to_string()]);
    try_("--canonicalize-missing on a path with .. and non‑existent parts".to_string(), &["realpath".to_string(), "--canonicalize-missing".to_string(), "/tmp/../nonexistent/../foo".to_string()]);
    try_("--logical: /bin/..  (bin is a symlink, logical resolves .. before following it)".to_string(), &["realpath".to_string(), "--logical".to_string(), "/bin/..".to_string()]);
    try_("default (--physical) for comparison: /bin/..".to_string(), &["realpath".to_string(), "--physical".to_string(), "/bin/..".to_string()]);
    try_("--physical: /bin/..  (explicit, same as default)".to_string(), &["realpath".to_string(), "--physical".to_string(), "/bin/..".to_string()]);
    try_("--strip (no symlink expansion) on /usr/bin/vi".to_string(), &["realpath".to_string(), "--strip".to_string(), "/usr/bin/vi".to_string()]);
    try_("--strip on /bin  (symlink /bin → usr/bin)".to_string(), &["realpath".to_string(), "--strip".to_string(), "/bin".to_string()]);
    try_("compare: default (--physical) on /bin".to_string(), &["realpath".to_string(), "/bin".to_string()]);
    { try_("--relative-to=/usr/bin for /usr/bin/sh".to_string(), &["realpath".to_string(), "--relative-to=/usr/bin".to_string(), "/usr/bin/sh".to_string()]); }
    { try_("--relative-to=/tmp for /etc/hostname".to_string(), &["realpath".to_string(), "--relative-to=/tmp".to_string(), "/etc/hostname".to_string()]); }
    { try_("--relative-to=/ for /etc/hostname".to_string(), &["realpath".to_string(), "--relative-to=/".to_string(), "/etc/hostname".to_string()]); }
    { try_("--relative-base=/etc for /etc/hostname (below /etc → relative)".to_string(), &["realpath".to_string(), "--relative-base=/etc".to_string(), "/etc/hostname".to_string()]); }
    { try_("--relative-base=/etc for /usr/bin/sh (not below /etc → absolute)".to_string(), &["realpath".to_string(), "--relative-base=/etc".to_string(), "/usr/bin/sh".to_string()]); }
    { try_("--relative-base=/ with --relative-to=/tmp  (combined)".to_string(), &["realpath".to_string(), "--relative-base=/".to_string(), "--relative-to=/tmp".to_string(), "/etc/hostname".to_string(), "/usr/bin/sh".to_string()]); }
    print!("==== --zero with two paths ====\n");
    print!("  $ realpath --zero /bin /usr/bin/sh\n");
    let rc_zero = (__sh_spawn_argv(&["realpath", "--zero", "/bin", "/usr/bin/sh"],None)).to_string();
    print!("  (raw output with NULs above; use od to verify):\n");
    print!("  ");
    let __sh_pbuf4: Vec<u8> = Vec::new();
    let _ = __sh_spawn(&format!("{}|{}", format!("{}|{}", "'realpath' '--zero' '/bin' '/usr/bin/sh'", "'od' '-A' 'n' '-t' 'x1z'"), "'head' '-3'"),Some(&__sh_pbuf4)); 
    print!("  exit code: {}\n\n", __sh_atoi(&rc_zero.clone()));
    { let __sh_buf = { try_("--quiet suppresses error message for a truly invalid path".to_string(), &["realpath".to_string(), "--quiet".to_string(), "/nonexistent_dir_xyzzy/foo".to_string()]); __SH_RET.lock().unwrap().trim() == "0" }; __SH_RC.set(if __sh_buf { 0 } else { 1 }); if !__sh_buf {
    }
    }
    { let __sh_buf = { try_("without --quiet for comparison (stderr appears)".to_string(), &["realpath".to_string(), "/nonexistent_dir_xyzzy/foo".to_string()]); __SH_RET.lock().unwrap().trim() == "0" }; __SH_RC.set(if __sh_buf { 0 } else { 1 }); if !__sh_buf {
    }
    }
    print!("=== All tests completed ===\n");
    std::process::ExitCode::SUCCESS
}

#[allow(dead_code)]
fn try_(p0: String, __rest: &[String]) {
    let __sh_loc_stdout: std::cell::RefCell<Option<String>> = std::cell::RefCell::new(None);
    let desc = p0.clone();
    shv!(__SHV_cmd, |v| *v.borrow_mut() = __rest.to_vec());
    __sh_print_words(&[vec![format!("==== {} ====", desc)]], true);
    print!("  $ ");
    __SH_RC.set(0);
    let __sh_items5 = shv!(__SHV_cmd, |v| v.borrow().clone());
    let mut __sh_index6: usize = 0;
    loop {
    if !(__sh_index6 < __sh_items5.len()) { break; }
        shv!(__SHV_arg, |v| *v.borrow_mut() = __sh_items5[__sh_index6].clone());
        if { let __sh_mapped = __sh_regex(&shv!(__SHV_arg, |v| v.borrow().clone()).to_string(), "[[:space:]]", ""); match __sh_mapped { Some(__sh_mapped) => __sh_mapped, None => { __SH_RC.set(2); false } } } {
            __sh_print_words(&[vec![format!("'{}' ", shv!(__SHV_arg, |v| v.borrow().clone()))]], false);
            __SH_RC.set(0);
        } else {
            __sh_print_words(&[vec![format!("{} ", shv!(__SHV_arg, |v| v.borrow().clone()))]], false);
            __SH_RC.set(0);
        }
    __sh_index6 += 1;
    }
    println!();
    __SH_RC.set(0);
    if __sh_loc_stdout.borrow().is_none() { *__sh_loc_stdout.borrow_mut() = Some(shv!(__SHV_stdout, |v| v.borrow().clone())); }
    shv!(__SHV_stdout, |v| *v.borrow_mut() = { let (__sh_ch, __sh_res) = __sh_capture_rc(&format!("{} 2> {}", __sh_wq(&shv!(__SHV_cmd, |v| v.borrow().clone()).iter().map(String::as_str).collect::<Vec<_>>()), __sh_q(&format!("/tmp/realpath_stderr.{}", std::process::id() as i64)))); __SH_RC.set(__sh_res); __sh_ch });
    let rc = __SH_RC.get().to_string();
    __SH_RC.set(0);
    let stderr = {
    let __sh_savedout = __SH_OUT.lock().unwrap().replace(Vec::new());
    { let __sh_buf = {
(__sh_spawn(&format!("{} 2> {}", __sh_wq(&["cat", &*(format!("/tmp/realpath_stderr.{}", std::process::id() as i64))]), __sh_q("/dev/null")),None)) == 0
}; __SH_RC.set(if __sh_buf { 0 } else { 1 }); if !__sh_buf {
        __SH_RC.set(0);
    }
    }
    let __sh_captured = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = __sh_savedout;
    let mut __sh_str = String::from_utf8_lossy(&__sh_captured).to_string();
    while __sh_str.ends_with('\n') { __sh_str.pop(); }
    __sh_str
};
    {
        let mut __sh_status: i32 = 0;
        let err_text = |__e: &std::io::Error| -> String { match __e.kind() {
            std::io::ErrorKind::NotFound => "No such file or directory".into(),
            std::io::ErrorKind::PermissionDenied => "Permission denied".into(),
            std::io::ErrorKind::AlreadyExists => "File exists".into(),
            std::io::ErrorKind::IsADirectory => "Is a directory".into(),
            std::io::ErrorKind::NotADirectory => "Not a directory".into(),
            _ => __e.to_string() } };
        for __sh_path in &vec![format!("/tmp/realpath_stderr.{}", std::process::id() as i64)] {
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
        __SH_RC.set(__sh_status);
    }
    if shv!(__SHV_stdout, |v| v.borrow().clone()) != "" {
        if __sh_fnmatch(&format!("*{}*", "\x00"), &shv!(__SHV_stdout, |v| v.borrow().clone())) {
            print!("  stdout (NUL‑terminated): ");
            __SH_RC.set(0);
            let mut __sh_pbuf7: Vec<u8> = Vec::new();
            {
    let __sh_savedout = __SH_OUT.lock().unwrap().replace(Vec::new());
    __sh_print_words(&[vec![shv!(__SHV_stdout, |v| v.borrow().clone())]], false);
    __SH_RC.set(0);
    __sh_pbuf7 = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = __sh_savedout;
}
            let _ = __sh_spawn_argv(&["od", "-A", "n", "-t", "x1z"],Some(&__sh_pbuf7)); 
            print!("\n");
            __SH_RC.set(0);
        } else {
            __sh_print_words(&[vec![format!("  stdout: {}\n", shv!(__SHV_stdout, |v| v.borrow().clone()))]], false);
            __SH_RC.set(0);
        }
    } else {
        print!("  stdout: (empty)\n");
        __SH_RC.set(0);
    }
    if stderr.clone() != "" {
        __sh_print_words(&[vec![format!("  stderr: {}\n", stderr)]], false);
        __SH_RC.set(0);
    } else {
        __SH_RC.set(0);
    }
    __sh_print_words(&[vec![format!("  exit code: {}\n\n", __sh_atoi(&rc.clone()))]], false);
    __SH_RC.set(0);
    if let Some(__sh_loc) = __sh_loc_stdout.take() { shv!(__SHV_stdout, |v| *v.borrow_mut() = __sh_loc); }
}
