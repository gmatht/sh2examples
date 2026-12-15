use std::sync::Mutex;
use std::cell::RefCell;

fn main() -> std::process::ExitCode {
    let __SHV_VAR: RefCell<String> = RefCell::new(String::new());
    let __SHV_VAR2: RefCell<String> = RefCell::new(String::new());
    *__SHV_VAR.borrow_mut() = "hello".to_string();
    *__SHV_VAR2.borrow_mut() = "world".to_string();
    { let __sh_c = format!("{} more {} text\n", __SHV_VAR.borrow().clone(), __SHV_VAR2.borrow().clone()); let _ = std::io::Write::write_all(&mut std::io::stdout(), __sh_c.as_bytes()); }
    print!("VAR=[hello]\n");
    print!("VAR2=[world]\n");
    std::process::ExitCode::SUCCESS
}
