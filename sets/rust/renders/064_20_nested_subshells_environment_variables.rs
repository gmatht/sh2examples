use std::cell::RefCell;

fn main() -> std::process::ExitCode {
    let __SHV_DEBUG: RefCell<String> = RefCell::new(String::new());
    let __SHV_LOG_LEVEL: RefCell<String> = RefCell::new(String::new());
    *__SHV_DEBUG.borrow_mut() = "1".to_string();
    std::env::set_var("DEBUG", "1");
    *__SHV_LOG_LEVEL.borrow_mut() = "verbose".to_string();
    std::env::set_var("LOG_LEVEL", "verbose");
    let __sh_sv0 = __SHV_DEBUG.borrow().clone();
    *__SHV_DEBUG.borrow_mut() = String::new();
    println!("Inner: LOG_LEVEL={}, DEBUG={}", __SHV_LOG_LEVEL.borrow().clone(), { let __sh_value = __SHV_DEBUG.borrow().clone(); if __sh_value.is_empty() { "unset".to_string() } else { __sh_value.to_string() } });
    *__SHV_DEBUG.borrow_mut() = __sh_sv0;
    println!("Outer: LOG_LEVEL={}, DEBUG={}", __SHV_LOG_LEVEL.borrow().clone(), __SHV_DEBUG.borrow().clone());
    std::process::ExitCode::SUCCESS
}
