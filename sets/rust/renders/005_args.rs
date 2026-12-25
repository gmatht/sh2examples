fn main() -> std::process::ExitCode {
    let __SHV_a: std::cell::RefCell<String> = std::cell::RefCell::new(String::new());
    let __sh_argv = || -> Vec<String> { std::env::args().skip(1).collect() };
    print!("== Argument count ==\n");
    println!("{}", __sh_argv().len() as i64);
    print!("== Arguments ==\n");
    let __sh_items0 = __sh_argv();
    let mut __sh_index1: usize = 0;
    loop {
    if !(__sh_index1 < __sh_items0.len()) { break; }
        *__SHV_a.borrow_mut() = __sh_items0[__sh_index1].clone();
        println!("Arg: {}", &*__SHV_a.borrow());
    __sh_index1 += 1;
    }
    std::process::ExitCode::SUCCESS
}
