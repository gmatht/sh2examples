use std::sync::{atomic::{AtomicBool, Ordering}, Mutex};
use std::cell::{Cell, RefCell};

static __SH_ARITH_WORD_FAIL: AtomicBool = AtomicBool::new(false);

fn __sh_print_words(ws: &[Vec<String>], nl: bool) {
    if __SH_ARITH_WORD_FAIL.swap(false, Ordering::Relaxed) { return; }
    let mut s = ws.iter().flatten().map(String::as_str).collect::<Vec<_>>().join(" ");
    if nl { s.push('\n'); }
    let _ = std::io::Write::write_all(&mut std::io::stdout(), s.as_bytes());
}

fn main() -> std::process::ExitCode {
    let __SH_RC: Cell<i32> = Cell::new(0);
    let __SHV_array: RefCell<Vec<String>> = RefCell::new(Vec::new());
    let index = 0i64;
    println!("{}", { let __sh_value = std::env::var("var").unwrap_or_default(); if __sh_value.is_empty() { format!("{}", { let __sh_value = std::env::var("default").unwrap_or_default(); if __sh_value.is_empty() { format!("{}", { let __sh_value = std::env::var("fallback").unwrap_or_default(); if __sh_value.is_empty() { "computed".to_string() } else { __sh_value.to_string() } }) } else { __sh_value.to_string() } }) } else { __sh_value.to_string() } });
    println!("{}", { let __sh_idx = index; let __sh_num = __SHV_array.borrow().len() as i64; let __sh_pos = if __sh_idx < 0 { __sh_num + __sh_idx } else { __sh_idx }; if __sh_pos >= 0 && __sh_pos < __sh_num { __SHV_array.borrow()[__sh_pos as usize].clone() } else { String::new() } });
    __SH_ARITH_WORD_FAIL.store(false, Ordering::Relaxed);
    { let __sh_wordlist = vec![{ __SH_ARITH_WORD_FAIL.store(true, Ordering::Relaxed); String::new() }]; let __sh_wordfail = __SH_ARITH_WORD_FAIL.swap(false, Ordering::Relaxed); if !__sh_wordfail { __sh_print_words(&[__sh_wordlist], true); } __SH_RC.set(if __sh_wordfail { 1 } else { 0 }); }
    std::process::ExitCode::from(__SH_RC.get() as u8)
}
