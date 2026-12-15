thread_local! { #[allow(non_upper_case_globals)] static __SHV_RESULT: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    print!("RESULT=[{}]\n", shv!(__SHV_RESULT, |v| v.borrow().clone()));
    std::process::ExitCode::SUCCESS
}

#[allow(dead_code)]
fn test() {
    print!("hello world\n");
    shv!(__SHV_RESULT, |v| *v.borrow_mut() = "test".to_string());
    }
