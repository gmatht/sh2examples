use std::sync::atomic::{AtomicBool, Ordering};
use std::cell::Cell;


fn __sh_split_words(s: &str) -> Vec<String> {
    s.split(|c: char| c == ' ' || c == '\t' || c == '\n').filter(|w| !w.is_empty()).map(str::to_string).collect()
}

fn main() -> std::process::ExitCode {
    let __SH_ARITH_ERR: AtomicBool = AtomicBool::new(false);
    let __SHV_x: Cell<i64> = Cell::new(0);
    let __sh_arith_value0 = { let __sh_value = 5; __SHV_x.set(__sh_value); __sh_value };
    let __sh_num1 = if __SH_ARITH_ERR.swap(false, Ordering::Relaxed) { 0 } else { __sh_arith_value0 };
    let _ = if __sh_num1 != 0 { 0 } else { 1 }; 
    let __sh_arith_value2 = { __SHV_x.set(__SHV_x.get() + 3); __SHV_x.get() };
    let __sh_num3 = if __SH_ARITH_ERR.swap(false, Ordering::Relaxed) { 0 } else { __sh_arith_value2 };
    let _ = if __sh_num3 != 0 { 0 } else { 1 }; 
    { let __sh_w = [__sh_split_words(&__SHV_x.get().to_string())].concat(); if !__sh_w.is_empty() { print!("{}", __sh_w.join(" ")); } println!(); }
    std::process::ExitCode::SUCCESS
}
