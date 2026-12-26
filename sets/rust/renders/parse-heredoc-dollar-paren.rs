use std::sync::atomic::Ordering;

static __SH_RC: std::sync::atomic::AtomicI32 = std::sync::atomic::AtomicI32::new(0);

static __SH_OUT: std::sync::Mutex<Option<Vec<u8>>> = std::sync::Mutex::new(None);
thread_local! { static __SH_OUTFILE_TL: std::cell::RefCell<Option<std::fs::File>> = const { std::cell::RefCell::new(None) }; }
static __SH_STDIN: std::sync::Mutex<Option<Box<dyn std::io::Read + Send>>> = std::sync::Mutex::new(None);

static __SH_ARITH_WORD_FAIL: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);
static __SH_RET: std::sync::Mutex<String> = std::sync::Mutex::new(String::new());

thread_local! { #[allow(non_upper_case_globals)] static __SHV_p: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }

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

#[allow(non_upper_case_globals)]
fn main() {
    __SHV_p.with(|v| *v.borrow_mut() = "/home/user/script".to_string());
    let result = {
    let __cap_state = __sh_cap_begin();
    __sh_print_words(&[{ let __si = { let __sp = __SHV_p.with(|v| v.borrow().clone()); __sp.strip_prefix("/").unwrap_or(&__sp).to_string() }; let __st = __si.strip_suffix('\n').unwrap_or(&__si); if __st.len() >= 6 && (__st.starts_with("list#") || __st.starts_with("obj#")) && __st[5..].parse::<usize>().is_ok() { vec![__si.to_string()] } else { __si.split(|c| c == ' ' || c == '\t' || c == '\n') .filter(|x| !x.is_empty()).map(|x| x.to_string()).collect::<Vec<String>>() } }], true, false);
    __SH_RC.store(0, Ordering::SeqCst);
    let __s = __sh_cap_end(__cap_state, false);
    __s
};
    println!("{}", result.clone());
}