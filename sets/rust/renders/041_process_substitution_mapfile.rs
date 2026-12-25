use std::sync::Mutex;
use std::cell::{Cell, RefCell};

static __SH_STDIN: Mutex<Option<Box<dyn std::io::Read + Send>>> = Mutex::new(None);

fn __sh_readline() -> (String, bool) { let mut br = std::io::BufReader::new(match __SH_STDIN.lock().unwrap().take() { Some(r) => r, None => Box::new(std::io::stdin()) }); let mut b: Vec<u8> = Vec::new(); use std::io::BufRead; let n = br.read_until(b'\n', &mut b).unwrap_or(0); *__SH_STDIN.lock().unwrap() = Some(Box::new(std::io::Cursor::new(br.buffer().to_vec()))); if b.last() == Some(&b'\n') { b.pop(); } (String::from_utf8_lossy(&b).to_string(), n > 0) }
fn __sh_mktemp() -> String {
    let t = format!("{}/tmp.XXXXXX", std::env::temp_dir().display());
    let b = t.trim_end_matches('X'); let n = t.len() - b.len();
    for i in 0..100000u64 { let s = format!("{}{:0w$x}", b, (std::process::id() as u64 + i * 0x9E37) & ((1u64 << (4 * n.min(16))) - 1), w = n);
        if (std::fs::File::create_new(&s).map(|_| ())).is_ok() { return s; } }
    String::new()
}

fn main() -> std::process::ExitCode {
    let __SH_STDIN_PATH: Mutex<Option<std::path::PathBuf>> = Mutex::new(None);
    let __SH_RC: Cell<i32> = Cell::new(0);
    let __SHV___ps_tmp0: RefCell<String> = RefCell::new(String::new());
    let __SHV_lines: RefCell<Vec<String>> = RefCell::new(Vec::new());
    print!("== readarray/mapfile ==\n");
    *__SHV___ps_tmp0.borrow_mut() = { let __sh_ch = __sh_mktemp(); __SH_RC.set(if __sh_ch.is_empty() { 1 } else { 0 }); __sh_ch };
    let _ = std::fs::write(__SHV___ps_tmp0.borrow().clone(), "x\ny\n");
    {
        let __oldin = __SH_STDIN.lock().unwrap().take();
        let __oldinp = __SH_STDIN_PATH.lock().unwrap().take();
        *__SH_STDIN.lock().unwrap() = Some(Box::new(std::fs::File::open(&__SHV___ps_tmp0.borrow().clone()).unwrap_or_else(|_| { let f = std::fs::File::open("/dev/null").unwrap(); f })));
        *__SH_STDIN_PATH.lock().unwrap() = Some(std::path::PathBuf::from(&__SHV___ps_tmp0.borrow().clone()));
        { let mut __lines: Vec<String> = Vec::new(); loop { let (__sh_line, __sh_gotline) = __sh_readline(); if !__sh_gotline { break; } __lines.push(__sh_line); } *__SHV_lines.borrow_mut() = __lines; }
        *__SH_STDIN.lock().unwrap() = __oldin;
        *__SH_STDIN_PATH.lock().unwrap() = __oldinp;
    }
    let __ps_saved_rc = __SH_RC.get();
    {
        let mut __sh_status: i32 = 0;
        let err_text = |__e: &std::io::Error| -> String { match __e.kind() {
            std::io::ErrorKind::NotFound => "No such file or directory".into(),
            std::io::ErrorKind::PermissionDenied => "Permission denied".into(),
            std::io::ErrorKind::AlreadyExists => "File exists".into(),
            std::io::ErrorKind::IsADirectory => "Is a directory".into(),
            std::io::ErrorKind::NotADirectory => "Not a directory".into(),
            _ => __e.to_string() } };
        for __sh_path in &vec![__SHV___ps_tmp0.borrow().clone()] {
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
    print!("{} ", &*__SHV_lines.borrow().join(" "));
    println!();
    std::process::ExitCode::SUCCESS
}
