#![allow(non_upper_case_globals)]
use std::sync::{atomic::{AtomicBool, Ordering}, Mutex};
use std::cell::{Cell, RefCell};


static __SH_ARITH_WORD_FAIL: AtomicBool = AtomicBool::new(false);

thread_local! {
static __SH_RC: Cell<i32> = Cell::new(0);
static __SH_OUTFILE_TL: RefCell<Option<std::fs::File>> = const { RefCell::new(None) };
static __SHV_tmpf: RefCell<String> = const { RefCell::new(String::new()) };
}

fn __sh_sink(b: &[u8]) {
    if __SH_OUTFILE_TL.with(|v| v.borrow_mut().as_mut().is_some_and(|f| { let _ = std::io::Write::write_all(f, b); true })) { return; }
    let _ = std::io::Write::write_all(&mut std::io::stdout(), b);
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    shv!(__SHV_tmpf, |v| *v.borrow_mut() = format!("/tmp/{}.txt", std::process::id() as i64));
    {
        let __oldout = __SH_OUTFILE_TL.with(|v| v.borrow_mut().take());
        __SH_OUTFILE_TL.with(|v| *v.borrow_mut() = Some(std::fs::File::create(&shv!(__SHV_tmpf, |v| v.borrow().clone())).unwrap_or_else(|_| std::fs::File::open("/dev/null").unwrap())));
        {if !__SH_ARITH_WORD_FAIL.swap(false, Ordering::Relaxed){__sh_sink(("hello").as_bytes());__sh_sink(b"\n");}};
        __SH_OUTFILE_TL.with(|v| *v.borrow_mut() = __oldout);
    }
    { { let p = shv!(__SHV_tmpf, |v| v.borrow().clone()); match std::fs::read(&p) {
        Ok(d) => __sh_sink(&d),
        Err(e) => {
            let m = match e.kind() {
                std::io::ErrorKind::NotFound => "No such file or directory".into(),
                std::io::ErrorKind::PermissionDenied => "Permission denied".into(),
                std::io::ErrorKind::IsADirectory => "Is a directory".into(),
                _ => e.to_string(),
            };
            eprintln!("cat: {}: {}", p, m);
        }
    } } }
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
                        eprintln!("rm: cannot remove '{}': {}", __sh_path, err_text(&__sh_err));
                        __sh_status = 1;
                    }
                }
                Err(__sh_err) => {
                        eprintln!("rm: cannot remove '{}': {}", __sh_path, err_text(&__sh_err));
                        __sh_status = 1;
                }
            }
        }
        __SH_RC.set(__sh_status);
    }
    std::process::ExitCode::from(__SH_RC.get() as u8)
}
