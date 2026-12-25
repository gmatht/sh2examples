fn main() -> std::process::ExitCode {
    let __SHV_LANG: std::cell::RefCell<String> = std::cell::RefCell::new(String::new());
    *__SHV_LANG.borrow_mut() = "C".to_string();
    std::env::set_var("LANG", "C");
    { let __sh_buf = "a" == "a"; let _ = if __sh_buf { 0 } else { 1 }; __sh_buf };
    print!("parsed OK\n");
    println!("done: {}", (0));
    std::process::ExitCode::SUCCESS
}
