fn main() -> std::process::ExitCode {
    let __SHV_maybe: std::cell::RefCell<String> = std::cell::RefCell::new(String::new());
    print!("== Default values ==\n");
    *__SHV_maybe.borrow_mut() = String::new();
    println!("{}", { let __sh_value = __SHV_maybe.borrow().clone(); if __sh_value.is_empty() { "default".to_string() } else { __sh_value.to_string() } });
    println!("{}", { let __sh_value = __SHV_maybe.borrow().clone(); if __sh_value.is_empty() { let __sh_default = "default".to_string(); *__SHV_maybe.borrow_mut() = __sh_default.clone(); __sh_default.clone() } else { __sh_value } });
    println!("{}", { let __sh_value = __SHV_maybe.borrow().clone(); if __sh_value.is_empty() { eprintln!("sh2: {}: {}", "maybe", "error"); std::process::exit(1); } __sh_value });
    std::process::ExitCode::SUCCESS
}
