#![allow(non_upper_case_globals)]
use std::sync::Mutex;
use std::cell::{Cell, RefCell};


static __SH_OUT: Mutex<Option<Vec<u8>>> = Mutex::new(None);

thread_local! {
static __SH_RC: Cell<i32> = Cell::new(0);
static __SHV_tmpf: RefCell<String> = const { RefCell::new(String::new()) };
}

fn __sh_mktemp(tmpl: &str) -> String {
    let t = if tmpl.is_empty() { format!("{}/tmp.XXXXXX", std::env::temp_dir().display()) } else { tmpl.into() };
    let b = t.trim_end_matches('X'); let n = t.len() - b.len();
    for i in 0..100000u64 { let s = format!("{}{:0w$x}", b, (std::process::id() as u64 + i * 0x9E37) & ((1u64 << (4 * n.min(16))) - 1), w = n);
        if (std::fs::File::create_new(&s).map(|_| ())).is_ok() { return s; } }
    String::new()
}

fn __sh_sink(b: &[u8]) {
    if let Some(o) = __SH_OUT.lock().unwrap().as_mut() { o.extend_from_slice(b); return; }
    let _ = std::io::Write::write_all(&mut std::io::stdout(), b);
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    shv!(__SHV_tmpf, |v| *v.borrow_mut() = { let __sh_ch = __sh_mktemp("/tmp/clobber_test.XXXXXX"); let _ = if __sh_ch.is_empty() { 1 } else { 0 }; __sh_ch });
    {
    }
    print!("clobber file exists={}\n", {
    let __sh_savedout = __SH_OUT.lock().unwrap().replace(Vec::new());
    { let __sh_buf = std::path::Path::new(&shv!(__SHV_tmpf, |v| v.borrow().clone())).is_file() && {
__sh_sink("yes\n".as_bytes());
(0) == 0
}; __SH_RC.set(if __sh_buf { 0 } else { 1 }); if !__sh_buf {
        __sh_sink("no\n".as_bytes());
    }
    }
    let __sh_captured = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = __sh_savedout;
    let mut __sh_str = String::from_utf8_lossy(&__sh_captured).to_string();
    while __sh_str.ends_with('\n') { __sh_str.pop(); }
    __sh_str
});
    {
        let mut __sh_status: i32 = 0;
        let err_text = |__e: &std::io::Error| -> String { match __e.kind() {
            std::io::ErrorKind::NotFound => "No such file or directory".into(),
            std::io::ErrorKind::PermissionDenied => "Permission denied".into(),
            std::io::ErrorKind::AlreadyExists => "File exists".into(),
            std::io::ErrorKind::IsADirectory => "Is a directory".into(),
            std::io::ErrorKind::NotADirectory => "Not a directory".into(),
            _ => __e.to_string() } };
        for __sh_path in &vec![shv!(__SHV_tmpf, |v| v.borrow().clone())] {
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
    std::process::ExitCode::from(__SH_RC.get() as u8)
}
