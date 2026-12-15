fn main() -> std::process::ExitCode {
    let __SHV_n: std::cell::RefCell<String> = std::cell::RefCell::new(String::new());
    *__SHV_n.borrow_mut() = "5".to_string();
    if __SHV_n.borrow().trim().parse::<i64>().unwrap_or(0) == 5 {
        print!("equal\n");
    } else {
    }
    print!("n=[{}]\n", &*__SHV_n.borrow());
    std::process::ExitCode::SUCCESS
}
