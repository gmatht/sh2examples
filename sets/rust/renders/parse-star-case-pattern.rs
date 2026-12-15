fn main() -> std::process::ExitCode {
    let __sh_arg = |i: usize| std::env::args().nth(i + 1).unwrap_or_default();
    if __sh_arg(0) == "0" {
        print!("zero\n");
    } else {
        print!("default\n");
    }
    std::process::ExitCode::SUCCESS
}
