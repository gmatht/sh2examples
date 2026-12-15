fn main() -> std::process::ExitCode {
    let __SHV_IFS: std::cell::RefCell<String> = std::cell::RefCell::new(" \t\n".to_string());
    *__SHV_IFS.borrow_mut() = "\n\t".to_string();
    print!("IFS value (hex)=");
    print!("$'\\n\\t'");
    print!("\n");
    std::process::ExitCode::SUCCESS
}
