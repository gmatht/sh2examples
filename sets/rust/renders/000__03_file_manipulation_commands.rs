use std::sync::atomic::Ordering;

static __SH_RC: std::sync::atomic::AtomicI32 = std::sync::atomic::AtomicI32::new(0);

static __SH_OUT: std::sync::Mutex<Option<Vec<u8>>> = std::sync::Mutex::new(None);
thread_local! { static __SH_OUTFILE_TL: std::cell::RefCell<Option<std::fs::File>> = const { std::cell::RefCell::new(None) }; }
static __SH_STDIN: std::sync::Mutex<Option<Box<dyn std::io::Read + Send>>> = std::sync::Mutex::new(None);

static __SH_RET: std::sync::Mutex<String> = std::sync::Mutex::new(String::new());

thread_local! { #[allow(non_upper_case_globals)] static __SHV_d: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }

fn __sh_puts(s: &str) {
    // constant-echo path for a program that DOES use a redirect/capture
    // sink: the caller has already joined the words and applied -n/-e,
    // so this only routes to the active sink before stdout. (A
    // runtime-free program emits a bare print! instead and never calls
    // this.)
    let mut used = false;
    __SH_OUTFILE_TL.with(|v| { if let Some(f) = v.borrow_mut().as_mut() { let _ = std::io::Write::write_all(f, s.as_bytes()); used = true; } });
    if used { return; }
    if let Some(b) = __SH_OUT.lock().unwrap().as_mut() {
        b.extend_from_slice(s.as_bytes());
        return;
    }
    print!("{}", s);
}

type __ShCapState = (Option<Vec<u8>>, Option<Box<dyn std::io::Read + Send>>, Option<std::fs::File>);
fn __sh_cap_begin() -> __ShCapState {
    let oldout = __SH_OUTFILE_TL.with(|v| v.borrow_mut().take());
    let old = __SH_OUT.lock().unwrap().take();
    *__SH_OUT.lock().unwrap() = Some(Vec::new());
    let oldin = __SH_STDIN.lock().unwrap().take();
    (old, oldin, oldout)
}

fn __sh_cap_end(st: __ShCapState, via_ret: bool) -> String {
    let (old, oldin, oldout) = st;
    *__SH_STDIN.lock().unwrap() = oldin;
    let cap_out = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = old;
    __SH_OUTFILE_TL.with(|v| *v.borrow_mut() = oldout);
    let mut s = if !via_ret { String::from_utf8_lossy(&cap_out).to_string() } else {
        let cap_ret = __SH_RET.lock().unwrap().clone();
        *__SH_RET.lock().unwrap() = String::new();
        if cap_out.is_empty() { cap_ret } else { String::from_utf8_lossy(&cap_out).to_string() }
    };
    // `$(...)` strips the trailing newlines
    while s.ends_with('\n') { s.pop(); }
    s
}

#[allow(non_upper_case_globals)]
fn main() {
    println!("{}", "=== File Manipulation Commands ===".to_string());
    println!("{}", "=== cp command ===".to_string());
    __SH_RC.store(0, Ordering::SeqCst);
    __SHV_d.with(|v| *v.borrow_mut() = { let (__c, __r) = { let __sc = std::process::Command::new("mktemp").arg("-d").stdin(std::process::Stdio::inherit()).output(); match __sc { Ok(__sc) => { let mut __ss = String::from_utf8_lossy(&__sc.stdout).to_string(); while __ss.ends_with('\n') { __ss.pop(); } (__ss, __sc.status.code().unwrap_or(1)) }, Err(e) => (String::new(), if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 }) } }; __SH_RC.store(__r, Ordering::SeqCst); __c });
    if !{ let __d = __SHV_d.with(|v| v.borrow().clone()); let __r = std::env::set_current_dir(&__d); if __r.is_ok() { std::env::set_var("PWD", std::env::current_dir().map(|p| p.display().to_string()).unwrap_or_default()); } __SH_RC.store(if __r.is_ok() { 0 } else { 1 }, Ordering::SeqCst); __r.is_ok() } {
        std::process::exit(1);
    }
    println!("{}", "".to_string());
    {
    __SH_RC.store(0, Ordering::SeqCst);
    let _ = std::io::Write::write_all(&mut std::fs::File::create("test_file.txt").unwrap_or_else(|_| std::fs::File::open("/dev/null").unwrap()), "test content\n".as_bytes());
    }
    let cp_result = {
    let __cap_state = __sh_cap_begin();
    if { let __r = { let _ = std::io::Write::flush(&mut std::io::stdout()); match std::process::Command::new("cp").arg("test_file.txt").arg("test_file_copy.txt").stdout(std::process::Stdio::piped()).spawn() {Ok(mut __cc) => { let mut __co: Vec<u8> = Vec::new(); if let Some(mut __cs) = __cc.stdout.take() { let _ = std::io::Read::read_to_end(&mut __cs, &mut __co); } let __cr = __cc.wait().map(|s| s.code().unwrap_or(1)).unwrap_or(1); if !__co.is_empty() { let mut __cu = false; __SH_OUTFILE_TL.with(|v| { if let Some(f) = v.borrow_mut().as_mut() { let _ = std::io::Write::write_all(f, &__co); __cu = true; } }); if !__cu { if let Some(b) = __SH_OUT.lock().unwrap().as_mut() { b.extend_from_slice(&__co); } else { let _ = std::io::Write::write_all(&mut std::io::stdout(), &__co); } } } __cr }, Err(e) => if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 } } }; __SH_RC.store(__r, Ordering::SeqCst); __r == 0 } {
        __sh_puts("Copy successful\n");
        __SH_RC.store(0, Ordering::SeqCst);
    }
    let __s = __sh_cap_end(__cap_state, false);
    __s
};
    println!("{}", format!("Copy result: {}", cp_result.clone()));
    __SH_RC.store(0, Ordering::SeqCst);
    if !{
__SH_RC.store({ let _ = std::io::Write::flush(&mut std::io::stdout()); match std::fs::File::create("/dev/null") { Ok(__rf) => match std::process::Command::new("ls").arg("test_file.txt").arg("test_file_copy.txt").arg("test_file_moved.txt").stderr(__rf).status() { Ok(s) => s.code().unwrap_or(1), Err(e) => if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 } }, Err(_) => 1 } }, Ordering::SeqCst);
__SH_RC.load(Ordering::SeqCst) == 0
} {
        print!("{}", "No test files found\n");
        __SH_RC.store(0, Ordering::SeqCst);
    }
    println!("{}", "".to_string());
    println!("{}", "=== mv command ===".to_string());
    __SH_RC.store(0, Ordering::SeqCst);
    let mv_result = {
    let __cap_state = __sh_cap_begin();
    if { let __r = { let _ = std::io::Write::flush(&mut std::io::stdout()); match std::process::Command::new("mv").arg("test_file_copy.txt").arg("test_file_moved.txt").stdout(std::process::Stdio::piped()).spawn() {Ok(mut __cc) => { let mut __co: Vec<u8> = Vec::new(); if let Some(mut __cs) = __cc.stdout.take() { let _ = std::io::Read::read_to_end(&mut __cs, &mut __co); } let __cr = __cc.wait().map(|s| s.code().unwrap_or(1)).unwrap_or(1); if !__co.is_empty() { let mut __cu = false; __SH_OUTFILE_TL.with(|v| { if let Some(f) = v.borrow_mut().as_mut() { let _ = std::io::Write::write_all(f, &__co); __cu = true; } }); if !__cu { if let Some(b) = __SH_OUT.lock().unwrap().as_mut() { b.extend_from_slice(&__co); } else { let _ = std::io::Write::write_all(&mut std::io::stdout(), &__co); } } } __cr }, Err(e) => if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 } } }; __SH_RC.store(__r, Ordering::SeqCst); __r == 0 } {
        __sh_puts("Move successful\n");
        __SH_RC.store(0, Ordering::SeqCst);
    }
    let __s = __sh_cap_end(__cap_state, false);
    __s
};
    println!("{}", format!("Move result: {}", mv_result.clone()));
    __SH_RC.store(0, Ordering::SeqCst);
    if !{
__SH_RC.store({ let _ = std::io::Write::flush(&mut std::io::stdout()); match std::fs::File::create("/dev/null") { Ok(__rf) => match std::process::Command::new("ls").arg("test_file.txt").arg("test_file_copy.txt").arg("test_file_moved.txt").stderr(__rf).status() { Ok(s) => s.code().unwrap_or(1), Err(e) => if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 } }, Err(_) => 1 } }, Ordering::SeqCst);
__SH_RC.load(Ordering::SeqCst) == 0
} {
        print!("{}", "No test files found\n");
        __SH_RC.store(0, Ordering::SeqCst);
    }
    println!("{}", "".to_string());
    println!("{}", "=== rm command ===".to_string());
    __SH_RC.store(0, Ordering::SeqCst);
    let rm_result = {
    let __cap_state = __sh_cap_begin();
    if { let __r = { let _ = std::io::Write::flush(&mut std::io::stdout()); match std::process::Command::new("rm").arg("test_file.txt").arg("test_file_moved.txt").stdout(std::process::Stdio::piped()).spawn() {Ok(mut __cc) => { let mut __co: Vec<u8> = Vec::new(); if let Some(mut __cs) = __cc.stdout.take() { let _ = std::io::Read::read_to_end(&mut __cs, &mut __co); } let __cr = __cc.wait().map(|s| s.code().unwrap_or(1)).unwrap_or(1); if !__co.is_empty() { let mut __cu = false; __SH_OUTFILE_TL.with(|v| { if let Some(f) = v.borrow_mut().as_mut() { let _ = std::io::Write::write_all(f, &__co); __cu = true; } }); if !__cu { if let Some(b) = __SH_OUT.lock().unwrap().as_mut() { b.extend_from_slice(&__co); } else { let _ = std::io::Write::write_all(&mut std::io::stdout(), &__co); } } } __cr }, Err(e) => if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 } } }; __SH_RC.store(__r, Ordering::SeqCst); __r == 0 } {
        __sh_puts("Remove successful\n");
        __SH_RC.store(0, Ordering::SeqCst);
    }
    let __s = __sh_cap_end(__cap_state, false);
    __s
};
    println!("{}", format!("Remove result: {}", rm_result.clone()));
    __SH_RC.store(0, Ordering::SeqCst);
    if !{
__SH_RC.store({ let _ = std::io::Write::flush(&mut std::io::stdout()); match std::fs::File::create("/dev/null") { Ok(__rf) => match std::process::Command::new("ls").arg("test_file.txt").arg("test_file_copy.txt").arg("test_file_moved.txt").stderr(__rf).status() { Ok(s) => s.code().unwrap_or(1), Err(e) => if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 } }, Err(_) => 1 } }, Ordering::SeqCst);
__SH_RC.load(Ordering::SeqCst) == 0
} {
        print!("{}", "No test files found\n");
        __SH_RC.store(0, Ordering::SeqCst);
    }
    println!("{}", "".to_string());
    println!("{}", "=== mkdir command ===".to_string());
    __SH_RC.store(0, Ordering::SeqCst);
    let mkdir_result = {
    let __cap_state = __sh_cap_begin();
    if { let __r = { let _ = std::io::Write::flush(&mut std::io::stdout()); match std::process::Command::new("mkdir").arg("test_dir").stdout(std::process::Stdio::piped()).spawn() {Ok(mut __cc) => { let mut __co: Vec<u8> = Vec::new(); if let Some(mut __cs) = __cc.stdout.take() { let _ = std::io::Read::read_to_end(&mut __cs, &mut __co); } let __cr = __cc.wait().map(|s| s.code().unwrap_or(1)).unwrap_or(1); if !__co.is_empty() { let mut __cu = false; __SH_OUTFILE_TL.with(|v| { if let Some(f) = v.borrow_mut().as_mut() { let _ = std::io::Write::write_all(f, &__co); __cu = true; } }); if !__cu { if let Some(b) = __SH_OUT.lock().unwrap().as_mut() { b.extend_from_slice(&__co); } else { let _ = std::io::Write::write_all(&mut std::io::stdout(), &__co); } } } __cr }, Err(e) => if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 } } }; __SH_RC.store(__r, Ordering::SeqCst); __r == 0 } {
        __sh_puts("Directory created\n");
        __SH_RC.store(0, Ordering::SeqCst);
    }
    let __s = __sh_cap_end(__cap_state, false);
    __s
};
    println!("{}", format!("Mkdir result: {}", mkdir_result.clone()));
    __SH_RC.store({ let _ = std::io::Write::flush(&mut std::io::stdout()); match std::process::Command::new("touch").arg("test_dir/file").status() { Ok(s) => s.code().unwrap_or(1), Err(e) => if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 } } }, Ordering::SeqCst);
    if !{
__SH_RC.store({ let _ = std::io::Write::flush(&mut std::io::stdout()); match std::fs::File::create("/dev/null") { Ok(__rf) => match std::process::Command::new("ls").arg("test_dir").stderr(__rf).status() { Ok(s) => s.code().unwrap_or(1), Err(e) => if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 } }, Err(_) => 1 } }, Ordering::SeqCst);
__SH_RC.load(Ordering::SeqCst) == 0
} {
        print!("{}", "Directory not found\n");
        __SH_RC.store(0, Ordering::SeqCst);
    }
    __SH_RC.store({ let _ = std::io::Write::flush(&mut std::io::stdout()); match std::process::Command::new("rm").arg("test_dir/file").status() { Ok(s) => s.code().unwrap_or(1), Err(e) => if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 } } }, Ordering::SeqCst);
    __SH_RC.store({ let _ = std::io::Write::flush(&mut std::io::stdout()); match std::process::Command::new("rmdir").arg("test_dir").status() { Ok(s) => s.code().unwrap_or(1), Err(e) => if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 } } }, Ordering::SeqCst);
    println!("{}", "".to_string());
    println!("{}", "=== touch command ===".to_string());
    __SH_RC.store(0, Ordering::SeqCst);
    let touch_result = {
    let __cap_state = __sh_cap_begin();
    if { let __r = { let _ = std::io::Write::flush(&mut std::io::stdout()); match std::process::Command::new("touch").arg("test_file.txt").stdout(std::process::Stdio::piped()).spawn() {Ok(mut __cc) => { let mut __co: Vec<u8> = Vec::new(); if let Some(mut __cs) = __cc.stdout.take() { let _ = std::io::Read::read_to_end(&mut __cs, &mut __co); } let __cr = __cc.wait().map(|s| s.code().unwrap_or(1)).unwrap_or(1); if !__co.is_empty() { let mut __cu = false; __SH_OUTFILE_TL.with(|v| { if let Some(f) = v.borrow_mut().as_mut() { let _ = std::io::Write::write_all(f, &__co); __cu = true; } }); if !__cu { if let Some(b) = __SH_OUT.lock().unwrap().as_mut() { b.extend_from_slice(&__co); } else { let _ = std::io::Write::write_all(&mut std::io::stdout(), &__co); } } } __cr }, Err(e) => if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 } } }; __SH_RC.store(__r, Ordering::SeqCst); __r == 0 } {
        __sh_puts("File touched\n");
        __SH_RC.store(0, Ordering::SeqCst);
    }
    let __s = __sh_cap_end(__cap_state, false);
    __s
};
    println!("{}", format!("Touch result: {}", touch_result.clone()));
    println!("{}", "".to_string());
    __SH_RC.store({ let _ = std::io::Write::flush(&mut std::io::stdout()); match std::process::Command::new("rm").arg("-f").arg("test_file.txt").arg("test_file_copy.txt").arg("test_file_moved.txt").status() { Ok(s) => s.code().unwrap_or(1), Err(e) => if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 } } }, Ordering::SeqCst);
    if !{
__SH_RC.store({ let _ = std::io::Write::flush(&mut std::io::stdout()); match std::fs::File::create("/dev/null") { Ok(__rf) => match std::process::Command::new("rm").arg("-r").arg("-f").arg("test_dir").stderr(__rf).status() { Ok(s) => s.code().unwrap_or(1), Err(e) => if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 } }, Err(_) => 1 } }, Ordering::SeqCst);
__SH_RC.load(Ordering::SeqCst) == 0
} {
        __SH_RC.store(0, Ordering::SeqCst);
    }
    let _ = { let __d = "/".to_string(); let __r = std::env::set_current_dir(&__d); if __r.is_ok() { std::env::set_var("PWD", std::env::current_dir().map(|p| p.display().to_string()).unwrap_or_default()); } __SH_RC.store(if __r.is_ok() { 0 } else { 1 }, Ordering::SeqCst); __r.is_ok() };
    __SH_RC.store({ let _ = std::io::Write::flush(&mut std::io::stdout()); match std::process::Command::new("rm").arg("-r").arg("-f").arg(__SHV_d.with(|v| v.borrow().clone())).status() { Ok(s) => s.code().unwrap_or(1), Err(e) => if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 } } }, Ordering::SeqCst);
    std::process::exit(__SH_RC.load(Ordering::SeqCst));
}