thread_local! { #[allow(non_upper_case_globals)] static __SHV_y: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }

fn __sh_split_words(s: &str) -> Vec<String> {
    s.split(|c: char| c == ' ' || c == '\t' || c == '\n').filter(|w| !w.is_empty()).map(str::to_string).collect()
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let _ = "hello".to_string();
    shv!(__SHV_y, |v| *v.borrow_mut() = format!("{}world", "hello"));
    { let __sh_w = [__sh_split_words(&shv!(__SHV_y, |v| v.borrow().clone()))].concat(); if !__sh_w.is_empty() { print!("{}", __sh_w.join(" ")); } println!(); }
    print!("x=[hello]\n");
    std::process::ExitCode::SUCCESS
}
