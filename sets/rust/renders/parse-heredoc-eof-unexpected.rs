use std::sync::Mutex;
use std::cell::RefCell;

thread_local! {
static __SHV_VAR: RefCell<String> = const { RefCell::new(String::new()) };
static __SHV_VAR2: RefCell<String> = const { RefCell::new(String::new()) };
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    shv!(__SHV_VAR, |v| *v.borrow_mut() = "hello".to_string());
    shv!(__SHV_VAR2, |v| *v.borrow_mut() = "world".to_string());
    { let __sh_c = format!("{} more {} text\n", shv!(__SHV_VAR, |v| v.borrow().clone()), shv!(__SHV_VAR2, |v| v.borrow().clone())); let _ = std::io::Write::write_all(&mut std::io::stdout(), __sh_c.as_bytes()); }
    print!("VAR=[hello]\n");
    print!("VAR2=[world]\n");
    std::process::ExitCode::SUCCESS
}
