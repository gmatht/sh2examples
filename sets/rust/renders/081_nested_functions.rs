
use std::cell::Cell;

thread_local! { #[allow(non_upper_case_globals)] static __SHV_msg: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }

fn main() -> std::process::ExitCode {
    outer();
    std::process::ExitCode::from(0 as u8)
}

#[allow(dead_code)]
fn outer() {
    let __sh_loc_msg: std::cell::RefCell<Option<String>> = std::cell::RefCell::new(None);
    __SHV_msg.with(|v| *v.borrow_mut() = "hello".to_string());
    
    inner();
    if let Some(__sh_loc) = __sh_loc_msg.take() { __SHV_msg.with(|v| *v.borrow_mut() = __sh_loc); }
}

#[allow(dead_code)]
fn inner() {
    println!("{}", __SHV_msg.with(|v| v.borrow().clone()));
    
}
