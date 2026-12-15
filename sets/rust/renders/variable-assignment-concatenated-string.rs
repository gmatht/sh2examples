thread_local! { #[allow(non_upper_case_globals)] static __SHV_dest_root: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }

fn __sh_split_words(s: &str) -> Vec<String> {
    s.split(|c: char| c == ' ' || c == '\t' || c == '\n').filter(|w| !w.is_empty()).map(str::to_string).collect()
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    shv!(__SHV_dest_root, |v| *v.borrow_mut() = format!("{}p3", std::env::var("emmccheck").unwrap_or_default()));
    { let __sh_w = [__sh_split_words(&shv!(__SHV_dest_root, |v| v.borrow().clone()))].concat(); if !__sh_w.is_empty() { print!("{}", __sh_w.join(" ")); } println!(); }
    std::process::ExitCode::SUCCESS
}
