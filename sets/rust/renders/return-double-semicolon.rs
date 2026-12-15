fn main() -> std::process::ExitCode {
    let __sh_arg = |i: usize| std::env::args().nth(i + 1).unwrap_or_default();
    if __sh_arg(0) == "foo" {
        return std::process::ExitCode::from(0 as u8);
    } else if __sh_arg(0) == "bar" {
        return std::process::ExitCode::from(0 as u8);
    } else {
        print!("unknown\n");
        
    }
    std::process::ExitCode::from(0 as u8)
}
