use std::cell::Cell;

fn main() -> std::process::ExitCode {
    let __SHV_x: std::cell::RefCell<String> = std::cell::RefCell::new(String::new());
    let mut r = String::new();
    { let __sh_buf = { let _ = { let __sh_value = "hello".to_string(); r = "hello".to_string(); __sh_value }; 0 == 0 }; let _ = if __sh_buf { 0 } else { 1 }; if !__sh_buf {
        let _ = { let _ = {
*__SHV_x.borrow_mut() = (if __sh_buf { 0 } else { 1 }).to_string();
(0) == 0
}; String::new() };
    }
    }
    println!("{}", r);
    print!("x=[{}]\n", &*__SHV_x.borrow());
    std::process::ExitCode::SUCCESS
}
