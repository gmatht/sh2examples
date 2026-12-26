use std::sync::atomic::Ordering;

static __SH_RC: std::sync::atomic::AtomicI32 = std::sync::atomic::AtomicI32::new(0);

static __SH_OUT: std::sync::Mutex<Option<Vec<u8>>> = std::sync::Mutex::new(None);
thread_local! { static __SH_OUTFILE_TL: std::cell::RefCell<Option<std::fs::File>> = const { std::cell::RefCell::new(None) }; }
static __SH_STDIN: std::sync::Mutex<Option<Box<dyn std::io::Read + Send>>> = std::sync::Mutex::new(None);
static __SH_STDIN_PATH: std::sync::Mutex<Option<std::path::PathBuf>> = std::sync::Mutex::new(None);
static __SH_BG: std::sync::Mutex<Vec<(u32, std::process::Child)>> = std::sync::Mutex::new(Vec::new());
static __SH_BGTHREADS: std::sync::Mutex<Vec<std::thread::JoinHandle<()>>> = std::sync::Mutex::new(Vec::new());
static __SH_PIPESTATUS: std::sync::Mutex<Vec<i32>> = std::sync::Mutex::new(Vec::new());

static __SH_BGPID: std::sync::atomic::AtomicI32 = std::sync::atomic::AtomicI32::new(0);

static __SH_RET: std::sync::Mutex<String> = std::sync::Mutex::new(String::new());

thread_local! { #[allow(non_upper_case_globals)] static __SHV_BGPID: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }

fn __sh_q(s: &str) -> String {
    let mut o = String::with_capacity(s.len() + 8);
    o.push('\'');
    for c in s.chars() {
        if c == '\'' { o.push_str("'\\''"); } else { o.push(c); }
    }
    o.push('\'');
    o
}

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

fn __sh_spawn(cmd: &str, input: Option<&[u8]>) -> i32 {
    // a shell-out inside a native stage inherits the stage's stdin
    // (`echo x | grep -f <(…)` — the grep reads the echo's buffer)
    let mut input = input.map(|d| d.to_vec());
    let stdin_path = __SH_STDIN_PATH.lock().unwrap().clone();
    if input.is_none() && stdin_path.is_none() {
        if let Some(mut r) = __SH_STDIN.lock().unwrap().take() {
            let mut d = Vec::new();
            let _ = std::io::Read::read_to_end(&mut r, &mut d);
            input = Some(d);
        }
    }
    let want_out = __SH_OUT.lock().unwrap().is_some() || __SH_OUTFILE_TL.with(|v| v.borrow().is_some());
    let mut c = std::process::Command::new("bash");
    c.arg("-c").arg(cmd);
    if !want_out {
        // the child inherits fd 1 raw — flush Rust's buffered stdout
        // first so prints BEFORE the child hit the pipe first
        let _ = std::io::Write::flush(&mut std::io::stdout());
    }
    if want_out { c.stdout(std::process::Stdio::piped()); }
    if input.is_none() {
        if let Some(p) = &stdin_path {
            // the child must see the REAL device fd (`tty < /dev/pts/5`
            // needs isatty, which a byte pipe lacks)
            if let Ok(f) = std::fs::File::open(p) {
                c.stdin(std::process::Stdio::from(f));
            }
        }
    }
    if input.is_some() { c.stdin(std::process::Stdio::piped()); }
    let mut ch = match c.spawn() { Ok(x) => x, Err(_) => return 1 };
    if let Some(data) = input {
        if let Some(mut si) = ch.stdin.take() { let _ = std::io::Write::write_all(&mut si, &data); }
    }
    let mut out = Vec::new();
    if let Some(mut so) = ch.stdout.take() {
        let _ = std::io::Read::read_to_end(&mut so, &mut out);
    }
    let rc = ch.wait().map(|s| s.code().unwrap_or(1)).unwrap_or(1);
    if !out.is_empty() {
        let mut used = false;
        __SH_OUTFILE_TL.with(|v| { if let Some(f) = v.borrow_mut().as_mut() { let _ = std::io::Write::write_all(f, &out); used = true; } });
        if !used {
            if let Some(b) = __SH_OUT.lock().unwrap().as_mut() {
                b.extend_from_slice(&out);
            } else {
                let _ = std::io::Write::write_all(&mut std::io::stdout(), &out);
            }
        }
    }
    rc
}

fn __sh_wait_all() {
    let hs = std::mem::take(&mut *__SH_BG.lock().unwrap());
    for (_, mut h) in hs { let _ = h.wait(); }
    let ths = std::mem::take(&mut *__SH_BGTHREADS.lock().unwrap());
    for th in ths { let _ = th.join(); }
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
    let _ = { let __d = "/tmp".to_string(); let __r = std::env::set_current_dir(&__d); if __r.is_ok() { std::env::set_var("PWD", std::env::current_dir().map(|p| p.display().to_string()).unwrap_or_default()); } __SH_RC.store(if __r.is_ok() { 0 } else { 1 }, Ordering::SeqCst); __r.is_ok() };
    {
    let _ = std::io::Write::write_all(&mut std::fs::File::create("grep_p_routes.txt").unwrap_or_else(|_| std::fs::File::open("/dev/null").unwrap()), "default via 10.0.0.1 dev eth0 proto dhcp src 10.0.0.1 metric 100\n".as_bytes());
    }
    {
    let _ = std::io::Write::write_all(&mut std::fs::File::create("grep_p_routes2.txt").unwrap_or_else(|_| std::fs::File::open("/dev/null").unwrap()), "default via 10.7.7.7 dev vpn_se proto static\n".as_bytes());
    }
    println!("{}", "-- functions.sh / softy: lookbehind -o extraction --".to_string());
    #[allow(non_snake_case)] let DEFAULT_ADAPTER = {
    let __cap_state = __sh_cap_begin();
    let mut __sh_pbuf0: Vec<u8> = Vec::new();
    __SH_PIPESTATUS.lock().unwrap().clear();
    __SH_RC.store(__sh_spawn(&format!("{} | {}", format!("{} | {}", format!("{} | {}", "'grep' 'default' 'grep_p_routes.txt'".to_string(), "'tail' '-1'".to_string()), "'grep' '-Eo' 'dev ([^[:space:]]+)'".to_string()), "'sed' 's/^dev //'".to_string()), Some(&__sh_pbuf0)), Ordering::SeqCst);
    __SH_PIPESTATUS.lock().unwrap().push(__SH_RC.load(Ordering::SeqCst));
    let __s = __sh_cap_end(__cap_state, false);
    __s
};
    println!("{}", format!("adapter=[{}]", DEFAULT_ADAPTER.clone()));
    println!("{}", "-- jobs.sh: lookbehind -o + grep -v + head -1 --".to_string());
    #[allow(non_snake_case)] let ADAPTER = {
    let __cap_state = __sh_cap_begin();
    let mut __sh_pbuf1: Vec<u8> = Vec::new();
    __SH_PIPESTATUS.lock().unwrap().clear();
    __SH_RC.store(__sh_spawn(&format!("{} | {}", format!("{} | {}", format!("{} | {}", format!("{} | {}", "'grep' 'default' 'grep_p_routes2.txt'".to_string(), "'grep' '-Eo' 'dev ([^[:space:]]+)'".to_string()), "'sed' 's/^dev //'".to_string()), "'grep' '-v' 'vpn_se'".to_string()), "'head' '-1'".to_string()), Some(&__sh_pbuf1)), Ordering::SeqCst);
    __SH_PIPESTATUS.lock().unwrap().push(__SH_RC.load(Ordering::SeqCst));
    let __s = __sh_cap_end(__cap_state, false);
    __s
};
    println!("{}", format!("adapter2=[{}]", { let __v = ADAPTER.clone(); if __v.is_empty() { "EMPTY".to_string() } else { __v.to_string() } }));
    #[allow(non_snake_case)] let ADAPTER3 = {
    let __cap_state = __sh_cap_begin();
    let mut __sh_pbuf2: Vec<u8> = Vec::new();
    __SH_PIPESTATUS.lock().unwrap().clear();
    __SH_RC.store(__sh_spawn(&format!("{} | {}", format!("{} | {}", format!("{} | {}", format!("{} | {}", "'grep' 'default' 'grep_p_routes.txt' 'grep_p_routes2.txt'".to_string(), "'grep' '-Eo' 'dev ([^[:space:]]+)'".to_string()), "'sed' 's/^dev //'".to_string()), "'grep' '-v' 'vpn_se'".to_string()), "'head' '-1'".to_string()), Some(&__sh_pbuf2)), Ordering::SeqCst);
    __SH_PIPESTATUS.lock().unwrap().push(__SH_RC.load(Ordering::SeqCst));
    let __s = __sh_cap_end(__cap_state, false);
    __s
};
    println!("{}", format!("adapter3=[{}]", { let __v = ADAPTER3.clone(); if __v.is_empty() { "EMPTY".to_string() } else { __v.to_string() } }));
    println!("{}", "-- snap-debug-info.sh: non-capturing group + \\s, -o --".to_string());
    {
    let _ = std::io::Write::write_all(&mut std::fs::File::create("grep_p_snap.txt").unwrap_or_else(|_| std::fs::File::open("/dev/null").unwrap()), "ID Status When\n1 Doing now\n2 Error now\n3 Doing now\n4 Error later\n".as_bytes());
    }
    #[allow(non_snake_case)] let DOINGS = {
    let __cap_state = __sh_cap_begin();
    let mut __sh_pbuf3: Vec<u8> = Vec::new();
    __SH_PIPESTATUS.lock().unwrap().clear();
    __SH_RC.store(__sh_spawn(&format!("{} | {}", format!("{} | {}", format!("{} | {}", "'cat' 'grep_p_snap.txt'".to_string(), "'tail' '-n' '+2'".to_string()), "'grep' '-Eo' '([0-9]+[[:space:]]+Doing)'".to_string()), "'awk' '{print $1}'".to_string()), Some(&__sh_pbuf3)), Ordering::SeqCst);
    __SH_PIPESTATUS.lock().unwrap().push(__SH_RC.load(Ordering::SeqCst));
    let __s = __sh_cap_end(__cap_state, false);
    __s
};
    println!("{}", format!("doings=[{}]", DOINGS.clone()));
    #[allow(non_snake_case)] let ERRORS = {
    let __cap_state = __sh_cap_begin();
    let mut __sh_pbuf4: Vec<u8> = Vec::new();
    __SH_PIPESTATUS.lock().unwrap().clear();
    __SH_RC.store(__sh_spawn(&format!("{} | {}", format!("{} | {}", format!("{} | {}", "'cat' 'grep_p_snap.txt'".to_string(), "'tail' '-n' '+2'".to_string()), "'grep' '-Eo' '([0-9]+[[:space:]]+Error)'".to_string()), "'awk' '{print $1}'".to_string()), Some(&__sh_pbuf4)), Ordering::SeqCst);
    __SH_PIPESTATUS.lock().unwrap().push(__SH_RC.load(Ordering::SeqCst));
    let __s = __sh_cap_end(__cap_state, false);
    __s
};
    println!("{}", format!("errors=[{}]", ERRORS.clone()));
    println!("{}", "-- softy: FQDN validation pattern (kept as grep -P) --".to_string());
    #[allow(non_snake_case)] let mut N = {
    let __cap_state = __sh_cap_begin();
    let mut __sh_pbuf5: Vec<u8> = Vec::new();
    __SH_PIPESTATUS.lock().unwrap().clear();
    {
    let __sh_oldout6 = __SH_OUTFILE_TL.with(|v| v.borrow_mut().take());
    let __old = __SH_OUT.lock().unwrap().take();
    *__SH_OUT.lock().unwrap() = Some(Vec::new());
    __sh_puts("sub.example.com\n");
    __SH_RC.store(0, Ordering::SeqCst);
    __sh_pbuf5 = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = __old;
    __SH_OUTFILE_TL.with(|v| *v.borrow_mut() = __sh_oldout6);
    __SH_PIPESTATUS.lock().unwrap().push(__SH_RC.load(Ordering::SeqCst));
}
    __SH_RC.store({ let _ = std::io::Write::flush(&mut std::io::stdout()); match std::process::Command::new("grep").arg("-P").arg("-c").arg("(?=^.{1,254}$)(^(?>(?!\\d+\\.)[a-zA-Z0-9_\\-]{1,63}\\.?)+(?:[a-zA-Z]{2,})$)").stdin(std::process::Stdio::piped()).stdout(std::process::Stdio::piped()).spawn() {Ok(mut __cc) => { if let Some(mut __ci) = __cc.stdin.take() { let _ = std::io::Write::write_all(&mut __ci, &__sh_pbuf5); } let mut __co: Vec<u8> = Vec::new(); if let Some(mut __cs) = __cc.stdout.take() { let _ = std::io::Read::read_to_end(&mut __cs, &mut __co); } let __cr = __cc.wait().map(|s| s.code().unwrap_or(1)).unwrap_or(1); if !__co.is_empty() { let mut __cu = false; __SH_OUTFILE_TL.with(|v| { if let Some(f) = v.borrow_mut().as_mut() { let _ = std::io::Write::write_all(f, &__co); __cu = true; } }); if !__cu { if let Some(b) = __SH_OUT.lock().unwrap().as_mut() { b.extend_from_slice(&__co); } else { let _ = std::io::Write::write_all(&mut std::io::stdout(), &__co); } } } __cr }, Err(e) => if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 } } }, Ordering::SeqCst);
    __SH_PIPESTATUS.lock().unwrap().push(__SH_RC.load(Ordering::SeqCst));
    let __s = __sh_cap_end(__cap_state, false);
    __s
};
    println!("{}", format!("fqdn-count={}", N.clone()));
    N = {
    let __cap_state = __sh_cap_begin();
    let mut __sh_pbuf7: Vec<u8> = Vec::new();
    __SH_PIPESTATUS.lock().unwrap().clear();
    {
    let __sh_oldout8 = __SH_OUTFILE_TL.with(|v| v.borrow_mut().take());
    let __old = __SH_OUT.lock().unwrap().take();
    *__SH_OUT.lock().unwrap() = Some(Vec::new());
    __sh_puts("192.168.1.1\n");
    __SH_RC.store(0, Ordering::SeqCst);
    __sh_pbuf7 = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = __old;
    __SH_OUTFILE_TL.with(|v| *v.borrow_mut() = __sh_oldout8);
    __SH_PIPESTATUS.lock().unwrap().push(__SH_RC.load(Ordering::SeqCst));
}
    __SH_RC.store({ let _ = std::io::Write::flush(&mut std::io::stdout()); match std::process::Command::new("grep").arg("-P").arg("-c").arg("(?=^.{1,254}$)(^(?>(?!\\d+\\.)[a-zA-Z0-9_\\-]{1,63}\\.?)+(?:[a-zA-Z]{2,})$)").stdin(std::process::Stdio::piped()).stdout(std::process::Stdio::piped()).spawn() {Ok(mut __cc) => { if let Some(mut __ci) = __cc.stdin.take() { let _ = std::io::Write::write_all(&mut __ci, &__sh_pbuf7); } let mut __co: Vec<u8> = Vec::new(); if let Some(mut __cs) = __cc.stdout.take() { let _ = std::io::Read::read_to_end(&mut __cs, &mut __co); } let __cr = __cc.wait().map(|s| s.code().unwrap_or(1)).unwrap_or(1); if !__co.is_empty() { let mut __cu = false; __SH_OUTFILE_TL.with(|v| { if let Some(f) = v.borrow_mut().as_mut() { let _ = std::io::Write::write_all(f, &__co); __cu = true; } }); if !__cu { if let Some(b) = __SH_OUT.lock().unwrap().as_mut() { b.extend_from_slice(&__co); } else { let _ = std::io::Write::write_all(&mut std::io::stdout(), &__co); } } } __cr }, Err(e) => if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 } } }, Ordering::SeqCst);
    __SH_PIPESTATUS.lock().unwrap().push(__SH_RC.load(Ordering::SeqCst));
    let __s = __sh_cap_end(__cap_state, false);
    __s
};
    println!("{}", format!("ip-count={}", N.clone()));
    println!("{}", "-- memtester.sh / terminateProcess.sh: pgrep -P (untouched) --".to_string());
    let __th = std::thread::spawn(move || {
    std::thread::sleep(std::time::Duration::from_secs_f64(("0.01".to_string()).trim().parse::<f64>().unwrap_or(0.0).max(0.0)));
    __SH_RC.store(0, Ordering::SeqCst);
});
__SH_BGTHREADS.lock().unwrap().push(__th);
    __SHV_BGPID.with(|v| *v.borrow_mut() = {{ let __p = __SH_BGPID.load(Ordering::SeqCst); if __p == 0 {{ String::new() }} else {{ __p.to_string() }} }});
    __SH_RC.store(0, Ordering::SeqCst);
    #[allow(non_snake_case)] let CPID = {
    let __cap_state = __sh_cap_begin();
    if !{
__SH_RC.store(__sh_spawn(&format!("{} 2> {}", format!("{}{}", "'pgrep' '-P' ", vec![__sh_q(&__SHV_BGPID.with(|v| v.borrow().clone())), "'no-such-name-xyz'".to_string()].join(" ")), "'/dev/null'".to_string()), None), Ordering::SeqCst);
__SH_RC.load(Ordering::SeqCst) == 0
} {
        __SH_RC.store(0, Ordering::SeqCst);
    }
    let __s = __sh_cap_end(__cap_state, false);
    __s
};
    println!("{}", format!("pgrep-no-match=[{}]", { let __v = CPID.clone(); if __v.is_empty() { "EMPTY".to_string() } else { __v.to_string() } }));
    {
        __sh_wait_all();
    }
    std::process::exit(0);
    std::process::exit(__SH_RC.load(Ordering::SeqCst));
}