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
    print!(" SECTION 1: Basic readonly variable\n");
    print!("============================================================\n");
    { __sh_fn_capture("01-readonly-var".to_string(), &["bash".to_string(), "-c".to_string(), "\n        readonly MY_VAR=\"hello_world\"\n        echo \"MY_VAR=${MY_VAR}\"\n        # Attempt to change it (will fail, but we capture)\n        MY_VAR=\"changed\" 2>/dev/null || echo \"Assignment denied: $?\"\n        echo \"MY_VAR after attempted change=${MY_VAR}\"\n    ".to_string()]); }
    print!("============================================================\n");
    print!(" SECTION 2: readonly -p  (print readonly variables)\n");
    print!("============================================================\n");
    { __sh_fn_capture("02-readonly-p".to_string(), &["bash".to_string(), "-c".to_string(), "\n        readonly FOO=alpha\n        readonly BAR=beta\n        readonly -p | head -5\n    ".to_string()]); }
    print!("============================================================\n");
    print!(" SECTION 3: readonly -f  (readonly functions)\n");
    print!("============================================================\n");
    { __sh_fn_capture("03-readonly-f".to_string(), &["bash".to_string(), "-c".to_string(), "\n        myfunc() { echo \"Hello from myfunc\"; }\n        readonly -f myfunc\n        myfunc\n        # Attempt to unset the function (will fail)\n        unset -f myfunc 2>/dev/null || echo \"unset -f denied\"\n        # Verify function still exists\n        myfunc\n    ".to_string()]); }
    print!("============================================================\n");
    print!(" SECTION 4: readonly -a  (indexed array)\n");
    print!("============================================================\n");
    { __sh_fn_capture("04-readonly-a".to_string(), &["bash".to_string(), "-c".to_string(), "\n        declare -a MY_ARR=(zero one two)\n        readonly -a MY_ARR\n        echo \"MY_ARR[0]=${MY_ARR[0]}\"\n        echo \"MY_ARR[1]=${MY_ARR[1]}\"\n        # Attempt to change an element (will fail)\n        MY_ARR[0]=ZERO 2>/dev/null || echo \"Array assignment denied\"\n        echo \"MY_ARR[0] after attempt=${MY_ARR[0]}\"\n    ".to_string()]); }
    print!("============================================================\n");
    print!(" SECTION 5: readonly -A  (associative array)\n");
    print!("============================================================\n");
    { __sh_fn_capture("05-readonly-A".to_string(), &["bash".to_string(), "-c".to_string(), "\n        declare -A MY_ASSOC=([key1]=val1 [key2]=val2)\n        readonly -A MY_ASSOC\n        echo \"MY_ASSOC[key1]=${MY_ASSOC[key1]}\"\n        echo \"MY_ASSOC[key2]=${MY_ASSOC[key2]}\"\n        # Attempt to change (will fail)\n        MY_ASSOC[key1]=CHANGED 2>/dev/null || echo \"Assoc assignment denied\"\n        echo \"MY_ASSOC[key1] after attempt=${MY_ASSOC[key1]}\"\n    ".to_string()]); }
    print!("============================================================\n");
    print!(" SECTION 6: readonly --  (no more options)\n");
    print!("============================================================\n");
    { __sh_fn_capture("06a-readonly-dash-ok".to_string(), &["bash".to_string(), "-c".to_string(), "\n        readonly -- MYVAR=hello\n        echo \"MYVAR=${MYVAR}\"\n        # Confirm it is indeed readonly\n        MYVAR=world 2>/dev/null || echo \"Assignment denied (expected)\"\n    ".to_string()]); }
    __sh_fn_capture("06b-readonly-dash-invalid".to_string(), &["bash".to_string(), "-c".to_string(), "\n        readonly -- -notvalid 2>&1 || true\n    ".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 7: Invalid variable name (error case)\n");
    print!("============================================================\n");
    __sh_fn_capture("07-invalid-name".to_string(), &["bash".to_string(), "-c".to_string(), "\n        readonly 123invalid 2>&1 || true\n    ".to_string()]);
    print!("============================================================\n");
    print!(" SECTION 8: readonly -f -p  (list readonly functions)\n");
    print!("============================================================\n");
    { __sh_fn_capture("08-readonly-f-p".to_string(), &["bash".to_string(), "-c".to_string(), "\n        f1() { :; }\n        f2() { :; }\n        readonly -f f1 f2\n        readonly -f -p | head -5\n    ".to_string()]); }
    println!();
    print!("All readonly demo sections completed.\n");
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
    shv!(__SHV_tmp_stdout, |v| *v.borrow_mut() = { let __sh_ch = __sh_mktemp("/tmp/readonly_demo_stdout_XXXXXX"); let _ = if __sh_ch.is_empty() { 1 } else { 0 }; __sh_ch });
    shv!(__SHV_tmp_stderr, |v| *v.borrow_mut() = { let __sh_ch = __sh_mktemp("/tmp/readonly_demo_stderr_XXXXXX"); let _ = if __sh_ch.is_empty() { 1 } else { 0 }; __sh_ch });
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
