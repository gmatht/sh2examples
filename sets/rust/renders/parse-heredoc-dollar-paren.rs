use std::sync::{atomic::{AtomicBool, Ordering}, Mutex};
use std::cell::RefCell;

static __SH_OUT: Mutex<Option<Vec<u8>>> = Mutex::new(None);
static __SH_ARITH_WORD_FAIL: AtomicBool = AtomicBool::new(false);

fn __sh_print_words(ws: &[Vec<String>], nl: bool) {
    if __SH_ARITH_WORD_FAIL.swap(false, Ordering::Relaxed) { return; }
    let mut s = ws.iter().flatten().map(String::as_str).collect::<Vec<_>>().join(" ");
    if nl { s.push('\n'); }
    __sh_sink(s.as_bytes());
}
fn __sh_split_words(s: &str) -> Vec<String> {
    s.split(|c: char| c == ' ' || c == '\t' || c == '\n').filter(|w| !w.is_empty()).map(str::to_string).collect()
}
fn __sh_sink(b: &[u8]) {
    if let Some(o) = __SH_OUT.lock().unwrap().as_mut() { o.extend_from_slice(b); }
}

fn main() -> std::process::ExitCode {
    let __SHV_p: RefCell<String> = RefCell::new(String::new());
    *__SHV_p.borrow_mut() = "/home/user/script".to_string();
    let result = {
    let __sh_savedout = __SH_OUT.lock().unwrap().replace(Vec::new());
    __sh_print_words(&[__sh_split_words(&{ let __sh_str: String = __SHV_p.borrow().clone().to_string(); if let Some(__sh_res) = __sh_str.strip_prefix("/") { __sh_res.to_string() } else { __sh_str } })], true);
    let __sh_captured = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = __sh_savedout;
    let mut __sh_str = String::from_utf8_lossy(&__sh_captured).to_string();
    while __sh_str.ends_with('\n') { __sh_str.pop(); }
    __sh_str
};
    println!("{}", result);
    std::process::ExitCode::SUCCESS
}
