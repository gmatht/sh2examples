thread_local! { #[allow(non_upper_case_globals)] static __SHV_i: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let __sh_argv = || -> Vec<String> { std::env::args().skip(1).collect() };
    let __sh_items0 = __sh_argv();
    let mut __sh_index1: usize = 0;
    loop {
    if !(__sh_index1 < __sh_items0.len()) { break; }
        shv!(__SHV_i, |v| *v.borrow_mut() = __sh_items0[__sh_index1].clone());
        println!("{}", shv!(__SHV_i, |v| v.borrow().clone()));
    __sh_index1 += 1;
    }
    let __sh_items2 = vec![__sh_argv().join(" ")];
    let mut __sh_index3: usize = 0;
    loop {
    if !(__sh_index3 < __sh_items2.len()) { break; }
        shv!(__SHV_i, |v| *v.borrow_mut() = __sh_items2[__sh_index3].clone());
        println!("{}", shv!(__SHV_i, |v| v.borrow().clone()));
    __sh_index3 += 1;
    }
    std::process::ExitCode::SUCCESS
}
