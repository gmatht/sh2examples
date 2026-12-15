
use std::cell::Cell;

thread_local! { #[allow(non_upper_case_globals)] static __SHV_x: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let mut r = String::new();
    { let __sh_buf = { let _ = { let __sh_value = "hello".to_string(); r = "hello".to_string(); __sh_value }; 0 == 0 }; let _ = if __sh_buf { 0 } else { 1 }; if !__sh_buf {
        let _ = { let _ = {
shv!(__SHV_x, |v| *v.borrow_mut() = (if __sh_buf { 0 } else { 1 }).to_string());
(0) == 0
}; String::new() };
    }
    }
    println!("{}", r);
    print!("x=[{}]\n", shv!(__SHV_x, |v| v.borrow().clone()));
    std::process::ExitCode::SUCCESS
}
