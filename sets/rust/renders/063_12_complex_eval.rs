fn main() -> std::process::ExitCode {
    let __SHV_result: std::cell::RefCell<String> = std::cell::RefCell::new(String::new());
    *__SHV_result.borrow_mut() = format!("{}", (std::env::var("var").unwrap_or_default().trim().parse::<i64>().unwrap_or(0) + 0).to_string());
    println!("Eval result: {}", &*__SHV_result.borrow());
    std::process::ExitCode::SUCCESS
}
