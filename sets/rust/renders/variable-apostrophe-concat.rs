
fn __sh_split_words(s: &str) -> Vec<String> {
    s.split(|c: char| c == ' ' || c == '\t' || c == '\n').filter(|w| !w.is_empty()).map(str::to_string).collect()
}

fn main() -> std::process::ExitCode {
    let __SHV_y: std::cell::RefCell<String> = std::cell::RefCell::new(String::new());
    let _ = "hello".to_string();
    *__SHV_y.borrow_mut() = format!("{}world", "hello");
    { let __sh_w = [__sh_split_words(&__SHV_y.borrow().clone())].concat(); if !__sh_w.is_empty() { print!("{}", __sh_w.join(" ")); } println!(); }
    print!("x=[hello]\n");
    std::process::ExitCode::SUCCESS
}
