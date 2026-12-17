#![allow(non_upper_case_globals)]
use std::sync::{atomic::{AtomicBool, Ordering}, Mutex};
use std::cell::{Cell, RefCell};

static __SH_OUT: Mutex<Option<Vec<u8>>> = Mutex::new(None);

static __SH_STDIN: Mutex<Option<Box<dyn std::io::Read + Send>>> = Mutex::new(None);

static __SH_ARITH_WORD_FAIL: AtomicBool = AtomicBool::new(false);

thread_local! {
static __SHV_d: RefCell<String> = const { RefCell::new(String::new()) };
static __SHV_files: RefCell<Vec<String>> = const { RefCell::new(Vec::new()) };
}

fn __sh_readline() -> (String, bool) { let mut br = std::io::BufReader::new(match __SH_STDIN.lock().unwrap().take() { Some(r) => r, None => Box::new(std::io::stdin()) }); let mut b: Vec<u8> = Vec::new(); use std::io::BufRead; let n = br.read_until(b'\n', &mut b).unwrap_or(0); *__SH_STDIN.lock().unwrap() = Some(Box::new(std::io::Cursor::new(br.buffer().to_vec()))); if b.last() == Some(&b'\n') { b.pop(); } (String::from_utf8_lossy(&b).to_string(), n > 0) }

fn __sh_sink(b: &[u8]) {
    if let Some(o) = __SH_OUT.lock().unwrap().as_mut() { o.extend_from_slice(b); return; }
    let _ = std::io::Write::write_all(&mut std::io::stdout(), b);
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let __sh_argv = || -> Vec<String> { std::env::args().skip(1).collect() };
    {
        let __oldin = __SH_STDIN.lock().unwrap().take();
        *__SH_STDIN.lock().unwrap() = Some(Box::new(std::io::Cursor::new(format!("{}\n", {
    let __sh_savedout = __SH_OUT.lock().unwrap().replace(Vec::new());
    let __cap_oldin = __SH_STDIN.lock().unwrap().take();
    let __sh_items0 = __sh_argv();
    let mut __sh_index1: usize = 0;
    loop {
    if !(__sh_index1 < __sh_items0.len()) { break; }
        shv!(__SHV_d, |v| *v.borrow_mut() = __sh_items0[__sh_index1].clone());
        {if !__SH_ARITH_WORD_FAIL.swap(false, Ordering::Relaxed){__sh_sink((shv!(__SHV_d, |v| v.borrow().clone())).as_bytes());__sh_sink(b"\n");}};
        
    __sh_index1 += 1;
    }
    *__SH_STDIN.lock().unwrap() = __cap_oldin;
    let __sh_captured = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = __sh_savedout;
    let mut __sh_str = String::from_utf8_lossy(&__sh_captured).to_string();
    while __sh_str.ends_with('\n') { __sh_str.pop(); }
    __sh_str
}).into_bytes())));
        { let mut __lines: Vec<String> = Vec::new(); loop { let (__sh_line, __sh_gotline) = __sh_readline(); if !__sh_gotline { break; } __lines.push(__sh_line); } shv!(__SHV_files, |v| *v.borrow_mut() = __lines); }
        
        *__SH_STDIN.lock().unwrap() = __oldin;
    }
    std::process::ExitCode::from(0 as u8)
}
