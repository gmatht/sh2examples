
fn __sh_split_words(s: &str) -> Vec<String> {
    s.split(|c: char| c == ' ' || c == '\t' || c == '\n').filter(|w| !w.is_empty()).map(str::to_string).collect()
}

fn main() -> std::process::ExitCode {
    let __SHV_a: std::cell::RefCell<String> = std::cell::RefCell::new(String::new());
    let __sv0_0: String;
    *__SHV_a.borrow_mut() = "1".to_string();
    { let __sh_w = [__sh_split_words(&__SHV_a.borrow().clone())].concat(); if !__sh_w.is_empty() { print!("{}", __sh_w.join(" ")); } println!(); }
    __sv0_0 = __SHV_a.borrow().clone();
    *__SHV_a.borrow_mut() = "2".to_string();
    { let __sh_w = [__sh_split_words(&__SHV_a.borrow().clone())].concat(); if !__sh_w.is_empty() { print!("{}", __sh_w.join(" ")); } println!(); }
    *__SHV_a.borrow_mut() = __sv0_0.clone();
    { let __sh_w = [__sh_split_words(&__SHV_a.borrow().clone())].concat(); if !__sh_w.is_empty() { print!("{}", __sh_w.join(" ")); } println!(); }
    { let __sh_w = [__sh_split_words(&__SHV_a.borrow().clone())].concat(); if !__sh_w.is_empty() { print!("{}", __sh_w.join(" ")); } println!(); }
    std::process::ExitCode::SUCCESS
}
