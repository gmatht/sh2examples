fn main() -> std::process::ExitCode {
    let __SHV_x: std::cell::RefCell<String> = std::cell::RefCell::new(String::new());
    print!("== Indexed arrays ==\n");
    let arr = ["one".to_string(), "two".to_string(), "three".to_string()];
    println!("{}", arr[1].clone());
    println!("{}", 3i64);
    let __sh_items0 = arr.to_vec();
    let mut __sh_index1: usize = 0;
    loop {
    if !(__sh_index1 < __sh_items0.len()) { break; }
        *__SHV_x.borrow_mut() = __sh_items0[__sh_index1].clone();
        print!("{} ", &*__SHV_x.borrow());
    __sh_index1 += 1;
    }
    println!();
    std::process::ExitCode::SUCCESS
}
