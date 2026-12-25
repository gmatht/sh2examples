
fn __sh_split_words(s: &str) -> Vec<String> {
    s.split(|c: char| c == ' ' || c == '\t' || c == '\n').filter(|w| !w.is_empty()).map(str::to_string).collect()
}

fn main() -> std::process::ExitCode {
    let __SHV_dest_root: std::cell::RefCell<String> = std::cell::RefCell::new(String::new());
    *__SHV_dest_root.borrow_mut() = format!("{}p3", std::env::var("emmccheck").unwrap_or_default());
    { let __sh_w = [__sh_split_words(&__SHV_dest_root.borrow().clone())].concat(); if !__sh_w.is_empty() { print!("{}", __sh_w.join(" ")); } println!(); }
    std::process::ExitCode::SUCCESS
}
