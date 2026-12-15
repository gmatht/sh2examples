thread_local! { #[allow(non_upper_case_globals)] static __SHV_LANG: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    shv!(__SHV_LANG, |v| *v.borrow_mut() = "C".to_string());
    std::env::set_var("LANG", "C");
    { let __sh_buf = "a" == "a"; let _ = if __sh_buf { 0 } else { 1 }; __sh_buf };
    print!("parsed OK\n");
    println!("done: {}", (0));
    std::process::ExitCode::SUCCESS
}
