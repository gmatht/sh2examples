use std::sync::Mutex;
use std::cell::RefCell;


fn __sh_spawn(cmd: &str) -> i32 {
    let mut c = std::process::Command::new("bash");
    c.args(["-c", cmd]);
    let _ = std::io::Write::flush(&mut std::io::stdout()); (c).spawn().map_or(1, |mut ch| ch.wait().map_or(1, |s| s.code().unwrap_or(1)))
}

fn main() -> std::process::ExitCode {
    let __SHV_var: RefCell<String> = RefCell::new(String::new());
    *__SHV_var.borrow_mut() = "hello".to_string();
    { let __sh_c = "content\n".to_string(); let _ = std::io::Write::write_all(&mut std::io::stdout(), __sh_c.as_bytes()); }
    let _ = __sh_spawn(&format!("{}", __SHV_var.borrow().clone())); 
    print!("var after eval=[{}]\n", &*__SHV_var.borrow());
    std::process::ExitCode::SUCCESS
}
