use std::sync::atomic::Ordering;

static __SH_RC: std::sync::atomic::AtomicI32 = std::sync::atomic::AtomicI32::new(0);

static __SH_OUT: std::sync::Mutex<Option<Vec<u8>>> = std::sync::Mutex::new(None);
thread_local! { static __SH_OUTFILE_TL: std::cell::RefCell<Option<std::fs::File>> = const { std::cell::RefCell::new(None) }; }

static __SH_ARITH_WORD_FAIL: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);

thread_local! { #[allow(non_upper_case_globals)] static __SHV_array: std::cell::RefCell<Vec<String>> = const { std::cell::RefCell::new(Vec::new()) }; }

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

#[allow(non_upper_case_globals)]
fn main() {
    __sh_print_words(&[vec![{ let __v = std::env::var("var").unwrap_or_default(); if __v.is_empty() { format!("{}", { let __v = std::env::var("default").unwrap_or_default(); if __v.is_empty() { format!("{}", { let __v = std::env::var("fallback").unwrap_or_default(); if __v.is_empty() { "computed".to_string() } else { __v.to_string() } }) } else { __v.to_string() } }) } else { __v.to_string() } }]], true, false);
    __sh_print_words(&[vec![{ let __k: i64 = 0; let __n = __SHV_array.with(|v| v.borrow().len()) as i64; let __idx = if __k < 0 { __n + __k } else { __k }; __SHV_array.with(|v| v.borrow().get(__idx as usize).cloned().unwrap_or_default()) }]], true, false);
    __SH_ARITH_WORD_FAIL.store(false, Ordering::SeqCst);
    { let __ws = vec![{ __SH_ARITH_WORD_FAIL.store(true, Ordering::SeqCst); String::new() }]; let __wf = __SH_ARITH_WORD_FAIL.swap(false, Ordering::SeqCst); if !__wf { __sh_print_words(&[__ws], true, false); } __SH_RC.store(if __wf { 1 } else { 0 }, Ordering::SeqCst); }
    std::process::exit(__SH_RC.load(Ordering::SeqCst));
}