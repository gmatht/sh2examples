use std::sync::atomic::Ordering;

static __SH_RC: std::sync::atomic::AtomicI32 = std::sync::atomic::AtomicI32::new(0);
static __SH_ARGV: std::sync::Mutex<Vec<String>> = std::sync::Mutex::new(Vec::new());

static __SH_ARITH_WORD_FAIL: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);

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
    print!("{}", s);
}

fn __sh_arg(i: usize) -> String {
    __SH_ARGV.lock().unwrap().get(i).cloned().unwrap_or_default()
}

fn main() {
    __SH_ARITH_WORD_FAIL.store(false, Ordering::SeqCst);
    { let __ws = vec![{ let __aw = (((__sh_arg(0).trim().parse::<i64>().unwrap_or(0) * 100) + __sh_arg(1).trim().parse::<i64>().unwrap_or(0))).to_string(); if __sh_arg(0).trim().is_empty() || __sh_arg(1).trim().is_empty() { __SH_ARITH_WORD_FAIL.store(true, Ordering::SeqCst); } __aw }]; let __wf = __SH_ARITH_WORD_FAIL.swap(false, Ordering::SeqCst); if !__wf { __sh_print_words(&[__ws], true, false); } __SH_RC.store(if __wf { 1 } else { 0 }, Ordering::SeqCst); }
    __sh_print_words(&[vec![format!("{}=[{}]\n", "n".to_string(), std::env::var("n").unwrap_or_default())]], false, false);
}