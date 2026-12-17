#![allow(non_upper_case_globals)]
use std::sync::Mutex;
use std::cell::{Cell, RefCell};


static __SH_RET: Mutex<String> = Mutex::new(String::new());

thread_local! {
static __SH_RC: Cell<i32> = Cell::new(0);
static __SHV_tmp_stderr: RefCell<String> = const { RefCell::new(String::new()) };
static __SHV_tmp_stdout: RefCell<String> = const { RefCell::new(String::new()) };
}

fn __sh_q(s: &str) -> String { format!("'{}'", s.replace('\'', "'\\''")) }

fn __sh_wq(ws: &[&str]) -> String {
    ws.iter().map(|w| __sh_q(w)).collect::<Vec<_>>().join(" ")
}

fn __sh_spawn(cmd: &str) -> i32 {
    let mut c = std::process::Command::new("bash");
    c.args(["-c", cmd]);
    let _ = std::io::Write::flush(&mut std::io::stdout()); (c).spawn().map_or(1, |mut ch| ch.wait().map_or(1, |s| s.code().unwrap_or(1)))
}

fn __sh_split_words(s: &str) -> Vec<String> {
    s.split(|c: char| c == ' ' || c == '\t' || c == '\n').filter(|w| !w.is_empty()).map(str::to_string).collect()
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
    print!("============================================================\n");
    print!(" SECTION 1: 'id' (default — current process)\n");
    print!("============================================================\n");
    __sh_fn_capture("01-default".to_string(), &["id".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 2: id -u  (effective user ID, numeric)\n");
    print!("============================================================\n");
    __sh_fn_capture("02-u".to_string(), &["id".to_string(), "-u".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 3: id -g  (effective group ID, numeric)\n");
    print!("============================================================\n");
    __sh_fn_capture("03-g".to_string(), &["id".to_string(), "-g".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 4: id -G  (all group IDs, numeric)\n");
    print!("============================================================\n");
    __sh_fn_capture("04-G".to_string(), &["id".to_string(), "-G".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 5: id -un  (effective user name)\n");
    print!("============================================================\n");
    __sh_fn_capture("05-un".to_string(), &["id".to_string(), "-un".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 6: id -gn  (effective group name)\n");
    print!("============================================================\n");
    __sh_fn_capture("06-gn".to_string(), &["id".to_string(), "-gn".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 7: id -Gn  (all group names)\n");
    print!("============================================================\n");
    __sh_fn_capture("07-Gn".to_string(), &["id".to_string(), "-Gn".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 8: id -ru  (real user ID, numeric)\n");
    print!("============================================================\n");
    __sh_fn_capture("08-ru".to_string(), &["id".to_string(), "-ru".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 9: id -rg  (real group ID, numeric)\n");
    print!("============================================================\n");
    __sh_fn_capture("09-rg".to_string(), &["id".to_string(), "-rg".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 10: id -rG  (real group IDs, numeric)\n");
    print!("============================================================\n");
    __sh_fn_capture("10-rG".to_string(), &["id".to_string(), "-rG".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 11: id -run  (real user name)\n");
    print!("============================================================\n");
    __sh_fn_capture("11-run".to_string(), &["id".to_string(), "-run".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 12: id -rgn  (real group name)\n");
    print!("============================================================\n");
    __sh_fn_capture("12-rgn".to_string(), &["id".to_string(), "-rgn".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 13: id -rGn  (real group names)\n");
    print!("============================================================\n");
    __sh_fn_capture("13-rGn".to_string(), &["id".to_string(), "-rGn".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 14: id -u -n  (separate options, equivalent to -un)\n");
    print!("============================================================\n");
    __sh_fn_capture("14-u-n".to_string(), &["id".to_string(), "-u".to_string(), "-n".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 15: id -r -u  (separate options, equivalent to -ru)\n");
    print!("============================================================\n");
    __sh_fn_capture("15-r-u".to_string(), &["id".to_string(), "-r".to_string(), "-u".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 16: id -G -z  (group IDs delimited by NUL)\n");
    print!("============================================================\n");
    __sh_fn_capture("16-Gz".to_string(), &["bash".to_string(), "-c".to_string(), "id -G -z | cat -v".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 17: id -Gn -z  (group names delimited by NUL)\n");
    print!("============================================================\n");
    __sh_fn_capture("17-Gnz".to_string(), &["bash".to_string(), "-c".to_string(), "id -Gn -z | cat -v".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 18: id -un -z  (user name with NUL terminator)\n");
    print!("============================================================\n");
    __sh_fn_capture("18-unz".to_string(), &["bash".to_string(), "-c".to_string(), "id -un -z | cat -v".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 19: id -Z  (security context — may not be available)\n");
    print!("============================================================\n");
    __sh_fn_capture("19-Z".to_string(), &["id".to_string(), "-Z".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 20: id root  (default output for user 'root')\n");
    print!("============================================================\n");
    __sh_fn_capture("20-root".to_string(), &["id".to_string(), "root".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 21: id -u root  (numeric UID of root)\n");
    print!("============================================================\n");
    __sh_fn_capture("21-u-root".to_string(), &["id".to_string(), "-u".to_string(), "root".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 22: id -g root  (numeric GID of root)\n");
    print!("============================================================\n");
    __sh_fn_capture("22-g-root".to_string(), &["id".to_string(), "-g".to_string(), "root".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 23: id -G root  (all group IDs of root, numeric)\n");
    print!("============================================================\n");
    __sh_fn_capture("23-G-root".to_string(), &["id".to_string(), "-G".to_string(), "root".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 24: id -un root  (user name of root)\n");
    print!("============================================================\n");
    __sh_fn_capture("24-un-root".to_string(), &["id".to_string(), "-un".to_string(), "root".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 25: id -ru root  (real user ID of root, numeric)\n");
    print!("============================================================\n");
    __sh_fn_capture("25-ru-root".to_string(), &["id".to_string(), "-ru".to_string(), "root".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 26: id -a  (compatibility flag — same as default)\n");
    print!("============================================================\n");
    __sh_fn_capture("26-a".to_string(), &["id".to_string(), "-a".to_string()]);
    println!();
    print!("All id demo sections completed.\n");
    {}
    std::process::exit(0);
}

#[allow(dead_code)]
fn __sh_fn_capture(p0: String, __rest: &[String]) {
    let __sh_loc_tmp_stderr: std::cell::RefCell<Option<String>> = std::cell::RefCell::new(None);
    let __sh_loc_tmp_stdout: std::cell::RefCell<Option<String>> = std::cell::RefCell::new(None);
    let label = p0.clone();
        if __sh_loc_tmp_stdout.borrow().is_none() { *__sh_loc_tmp_stdout.borrow_mut() = Some(shv!(__SHV_tmp_stdout, |v| v.borrow().clone())); }
        if __sh_loc_tmp_stderr.borrow().is_none() { *__sh_loc_tmp_stderr.borrow_mut() = Some(shv!(__SHV_tmp_stderr, |v| v.borrow().clone())); }
    shv!(__SHV_tmp_stdout, |v| *v.borrow_mut() = { let __sh_ch = __sh_mktemp("/tmp/id_demo_stdout_XXXXXX"); let _ = if __sh_ch.is_empty() { 1 } else { 0 }; __sh_ch });
    shv!(__SHV_tmp_stderr, |v| *v.borrow_mut() = { let __sh_ch = __sh_mktemp("/tmp/id_demo_stderr_XXXXXX"); let _ = if __sh_ch.is_empty() { 1 } else { 0 }; __sh_ch });
    let ec = (__sh_split_words(&(__sh_spawn(&format!("{} 2> {}", format!("{} > {}", __sh_wq(&__rest.to_vec().iter().map(String::as_str).collect::<Vec<_>>()), __sh_q(&shv!(__SHV_tmp_stdout, |v| v.borrow().clone()))), __sh_q(&shv!(__SHV_tmp_stderr, |v| v.borrow().clone()))))).to_string())).join(" ");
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
            }
    if se.clone() != "" {
        println!("  stderr  : {}", se);
            } else {
            }
    println!();
    let __sh_value = ec.clone(); *__SH_RET.lock().unwrap() = __sh_value.clone(); __SH_RC.set((match (&__sh_value).trim().parse::<i64>() { Ok(n) => (n & 0xff) as i32, Err(_) => 255 }));
    if let Some(__sh_loc) = __sh_loc_tmp_stderr.take() { shv!(__SHV_tmp_stderr, |v| *v.borrow_mut() = __sh_loc); }
    if let Some(__sh_loc) = __sh_loc_tmp_stdout.take() { shv!(__SHV_tmp_stdout, |v| *v.borrow_mut() = __sh_loc); }
    return;
}
