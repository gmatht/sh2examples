use std::sync::atomic::Ordering;

static __SH_RC: std::sync::atomic::AtomicI32 = std::sync::atomic::AtomicI32::new(0);

static __SH_OUT: std::sync::Mutex<Option<Vec<u8>>> = std::sync::Mutex::new(None);
thread_local! { static __SH_OUTFILE_TL: std::cell::RefCell<Option<std::fs::File>> = const { std::cell::RefCell::new(None) }; }
static __SH_STDIN: std::sync::Mutex<Option<Box<dyn std::io::Read + Send>>> = std::sync::Mutex::new(None);

static __SH_ARITH_WORD_FAIL: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);
static __SH_RET: std::sync::Mutex<String> = std::sync::Mutex::new(String::new());

fn __sh_print_words(ws: &[Vec<String>], nl: bool, esc: bool) {
    // no echo in this program used -e, so `esc` is always false — the
    // unescape arm (and its __sh_echo_esc dependency) is compiled out.
    let _ = esc;
    // a word's `$((…))` arith expansion FAILED (an empty positional
    // makes the expanded text a syntax error) — bash suppresses the
    // WHOLE simple command, not just the word
    if __SH_ARITH_WORD_FAIL.swap(false, Ordering::SeqCst) { return; }
    let mut s = String::new();
    let mut first = true;
    for w in ws {
        for x in w {
            if !first { s.push(' '); }
            first = false;
            s.push_str(x);
        }
    }
    if nl { s.push('\n'); }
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

fn main() {
    let script_dir = {
    let __cap_state = __sh_cap_begin();
    if { let __d = { let (__c, __r) = { let __sc = std::process::Command::new("dirname").arg(std::env::args().next().unwrap_or_default()).stdin(std::process::Stdio::inherit()).output(); match __sc { Ok(__sc) => { let mut __ss = String::from_utf8_lossy(&__sc.stdout).to_string(); while __ss.ends_with('\n') { __ss.pop(); } (__ss, __sc.status.code().unwrap_or(1)) }, Err(e) => (String::new(), if e.kind() == std::io::ErrorKind::NotFound { 127 } else { 126 }) } }; __SH_RC.store(__r, Ordering::SeqCst); __c }; let __r = std::env::set_current_dir(&__d); if __r.is_ok() { std::env::set_var("PWD", std::env::current_dir().map(|p| p.display().to_string()).unwrap_or_default()); } __SH_RC.store(if __r.is_ok() { 0 } else { 1 }, Ordering::SeqCst); __r.is_ok() } {
        __sh_print_words(&[vec![std::env::current_dir().map(|p| p.display().to_string()).unwrap_or_default()]], true, false);
        __SH_RC.store(0, Ordering::SeqCst);
    }
    let __s = __sh_cap_end(__cap_state, false);
    __s
};
    println!("{}", script_dir.clone());
}