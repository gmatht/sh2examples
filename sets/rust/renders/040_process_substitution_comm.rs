use std::cell::{Cell, RefCell};


fn __sh_mktemp() -> String {
    let t = format!("{}/tmp.XXXXXX", std::env::temp_dir().display());
    let b = t.trim_end_matches('X'); let n = t.len() - b.len();
    for i in 0..100000u64 { let s = format!("{}{:0w$x}", b, (std::process::id() as u64 + i * 0x9E37) & ((1u64 << (4 * n.min(16))) - 1), w = n);
        if (std::fs::File::create_new(&s).map(|_| ())).is_ok() { return s; } }
    String::new()
}
fn __sh_spawn_argv(argv: &[&str]) -> i32 {
    if argv.is_empty() { return 0; }
    let mut c = std::process::Command::new(argv[0]);
    c.args(&argv[1..]);
    let _ = std::io::Write::flush(&mut std::io::stdout()); (c).spawn().map_or(1, |mut ch| ch.wait().map_or(1, |s| s.code().unwrap_or(1)))
}

fn main() -> std::process::ExitCode {
    let __SH_RC: Cell<i32> = Cell::new(0);
    let __SHV___ps_tmp0: RefCell<String> = RefCell::new(String::new());
    let __SHV___ps_tmp1: RefCell<String> = RefCell::new(String::new());
    print!("== Process substitution with comm ==\n");
    *__SHV___ps_tmp0.borrow_mut() = { let __sh_ch = __sh_mktemp(); let _ = if __sh_ch.is_empty() { 1 } else { 0 }; __sh_ch };
    let _ = std::fs::write(__SHV___ps_tmp0.borrow().clone(), "a\nb\n");
    *__SHV___ps_tmp1.borrow_mut() = { let __sh_ch = __sh_mktemp(); let _ = if __sh_ch.is_empty() { 1 } else { 0 }; __sh_ch };
    let _ = std::fs::write(__SHV___ps_tmp1.borrow().clone(), "b\nc\n");
    println!("exit: {}", (__sh_spawn_argv(&["comm", "-12", &*(&*__SHV___ps_tmp0.borrow()), &*(&*__SHV___ps_tmp1.borrow())])));
    {
        let mut __sh_status: i32 = 0;
        let err_text = |__e: &std::io::Error| -> String { match __e.kind() {
            std::io::ErrorKind::NotFound => "No such file or directory".into(),
            std::io::ErrorKind::PermissionDenied => "Permission denied".into(),
            std::io::ErrorKind::AlreadyExists => "File exists".into(),
            std::io::ErrorKind::IsADirectory => "Is a directory".into(),
            std::io::ErrorKind::NotADirectory => "Not a directory".into(),
            _ => __e.to_string() } };
        for __sh_path in &vec![__SHV___ps_tmp0.borrow().clone(), __SHV___ps_tmp1.borrow().clone()] {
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
