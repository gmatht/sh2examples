
fn __sh_cutat_last(s: &str, d: &str, head: bool) -> String {
    match s.rfind(d) { Some(i) => if head { s[..i].to_string() } else { s[i + d.len()..].to_string() }, None => s.to_string() }
}

fn main() -> std::process::ExitCode {
    let __SHV_maybe: std::cell::RefCell<String> = std::cell::RefCell::new(String::new());
    print!("== Case modification in parameter expansion ==\n");
    let name = "world".to_string();
    println!("{}", name.to_uppercase());
    println!("{}", name.to_lowercase());
    print!("World\n");
    print!("== Advanced parameter expansion ==\n");
    let path = "/tmp/013_param_expansion_file.txt".to_string();
    println!("{}", __sh_cutat_last(&(path.clone()), "/", false));
    println!("{}", __sh_cutat_last(&(path.clone()), "/", true));
    print!("aXXa\n");
    print!("== More parameter expansion ==\n");
    print!(" world\n");
    print!("hello \n");
    print!("hell0 w0rld\n");
    print!("== Default values ==\n");
    *__SHV_maybe.borrow_mut() = String::new();
    println!("{}", { let __sh_value = __SHV_maybe.borrow().clone(); if __sh_value.is_empty() { "default".to_string() } else { __sh_value.to_string() } });
    println!("{}", { let __sh_value = __SHV_maybe.borrow().clone(); if __sh_value.is_empty() { let __sh_default = "default".to_string(); *__SHV_maybe.borrow_mut() = __sh_default.clone(); __sh_default.clone() } else { __sh_value } });
    println!("{}", { let __sh_value = __SHV_maybe.borrow().clone(); if __sh_value.is_empty() { eprintln!("sh2: {}: {}", "maybe", "error"); std::process::exit(1); } __sh_value });
    std::process::ExitCode::SUCCESS
}
