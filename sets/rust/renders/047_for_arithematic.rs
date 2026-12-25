use std::cell::RefCell;


fn __sh_split_words(s: &str) -> Vec<String> {
    s.split(|c: char| c == ' ' || c == '\t' || c == '\n').filter(|w| !w.is_empty()).map(str::to_string).collect()
}

fn main() -> std::process::ExitCode {
    let __SHV_i: RefCell<String> = RefCell::new(String::new());
    let __SHV_j: RefCell<String> = RefCell::new(String::new());
    *__SHV_j.borrow_mut() = "1".to_string();
    for __sh_w0 in ["1", "2", "3", "4", "5"] {
        *__SHV_i.borrow_mut() = __sh_w0.to_string();
        { let __sh_rhs = (__SHV_j.borrow().trim().parse::<i64>().unwrap_or(0) * __SHV_i.borrow().trim().parse::<i64>().unwrap_or(0)).to_string(); *__SHV_j.borrow_mut() = __sh_rhs; }
    }
    { let __sh_w = [__sh_split_words(&__SHV_j.borrow().clone())].concat(); if !__sh_w.is_empty() { print!("{}", __sh_w.join(" ")); } println!(); }
    std::process::ExitCode::SUCCESS
}
