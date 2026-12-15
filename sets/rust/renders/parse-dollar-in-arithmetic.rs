use std::sync::atomic::{AtomicBool, Ordering};

static __SH_ARITH_WORD_FAIL: AtomicBool = AtomicBool::new(false);

fn __sh_print_words(ws: &[Vec<String>], nl: bool) {
    if __SH_ARITH_WORD_FAIL.swap(false, Ordering::Relaxed) { return; }
    let mut s = ws.iter().flatten().map(String::as_str).collect::<Vec<_>>().join(" ");
    if nl { s.push('\n'); }
    __sh_sink(s.as_bytes());
}

fn __sh_sink(b: &[u8]) {
    let _ = std::io::Write::write_all(&mut std::io::stdout(), b);
}

fn main() -> std::process::ExitCode {
    let __sh_arg = |i: usize| std::env::args().nth(i + 1).unwrap_or_default();
    __SH_ARITH_WORD_FAIL.store(false, Ordering::Relaxed);
    { let __sh_wordlist = vec![{ let __sh_arith_word = (((__sh_arg(0).trim().parse::<i64>().unwrap_or(0) * 100) + __sh_arg(1).trim().parse::<i64>().unwrap_or(0))).to_string(); if __sh_arg(0).trim().is_empty() || __sh_arg(1).trim().is_empty() { __SH_ARITH_WORD_FAIL.store(true, Ordering::Relaxed); } __sh_arith_word }]; let __sh_wordfail = __SH_ARITH_WORD_FAIL.swap(false, Ordering::Relaxed); if !__sh_wordfail { __sh_print_words(&[__sh_wordlist], true); } let _ = if __sh_wordfail { 1 } else { 0 }; }
    print!("n=[{}]\n", std::env::var("n").unwrap_or_default());
    std::process::ExitCode::SUCCESS
}
