use std::sync::Mutex;
use std::cell::Cell;

static __SH_OUT: Mutex<Option<Vec<u8>>> = Mutex::new(None);

fn __sh_q(s: &str) -> String { format!("'{}'", s.replace('\'', "'\\''")) }
fn __sh_exec_child(mut c: std::process::Command) -> (Vec<u8>, i32) {
    use std::io::Write;
    use std::process::Stdio;
    if __SH_OUT.lock().unwrap().is_some() { c.stdout(Stdio::piped()); } else { let _ = std::io::stdout().flush(); }
    let Ok(mut ch) = c.spawn() else { return (Vec::new(), 1) };
    ch.wait_with_output().map_or((Vec::new(), 1), |o| (o.stdout, o.status.code().unwrap_or(1)))
}
fn __sh_spawn(cmd: &str) -> i32 {
    let mut c = std::process::Command::new("bash");
    c.args(["-c", cmd]);
    let (out, rc) = __sh_exec_child(c);
    __sh_sink(&out);
    rc
}
fn __sh_sink(b: &[u8]) {
    if let Some(o) = __SH_OUT.lock().unwrap().as_mut() { o.extend_from_slice(b); return; }
    let _ = std::io::Write::write_all(&mut std::io::stdout(), b);
}

fn main() -> std::process::ExitCode {
    let __SH_RC: Cell<i32> = Cell::new(0);
    let _ = __sh_spawn(&format!("{} > {}", "''", __sh_q("somefile"))); 
    print!("standalone redirect file size={}\n", {
    let __sh_savedout = __SH_OUT.lock().unwrap().replace(Vec::new());
    { let __sh_buf = {
(__sh_spawn(&format!("{} 2> {}", "'stat' '-c%s' 'somefile'", __sh_q("/dev/null")))) == 0
}; __SH_RC.set(if __sh_buf { 0 } else { 1 }); if !__sh_buf {
        let _ = __sh_spawn(&format!("{} < {}", "'wc' '-c'", __sh_q("somefile"))); 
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
        for __sh_path in &vec!["somefile".to_string()] {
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
