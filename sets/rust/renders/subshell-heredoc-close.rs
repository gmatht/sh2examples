#![allow(non_upper_case_globals)]
use std::sync::Mutex;
use std::cell::RefCell;

thread_local! {
static __SHV_var: RefCell<String> = const { RefCell::new(String::new()) };
}

fn __sh_spawn(cmd: &str) -> i32 {
    let mut c = std::process::Command::new("bash");
    c.args(["-c", cmd]);
    let _ = std::io::Write::flush(&mut std::io::stdout()); (c).spawn().map_or(1, |mut ch| ch.wait().map_or(1, |s| s.code().unwrap_or(1)))
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    shv!(__SHV_var, |v| *v.borrow_mut() = "hello".to_string());
    { let __sh_c = "content\n".to_string(); let _ = std::io::Write::write_all(&mut std::io::stdout(), __sh_c.as_bytes()); }
    let _ = __sh_spawn(&format!("{}", shv!(__SHV_var, |v| v.borrow().clone()))); 
    print!("var after eval=[{}]\n", shv!(__SHV_var, |v| v.borrow().clone()));
    std::process::ExitCode::SUCCESS
}
