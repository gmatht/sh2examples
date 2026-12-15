fn main() -> std::process::ExitCode {
    let __sh_arg = |i: usize| std::env::args().nth(i + 1).unwrap_or_default();
    if __sh_arg(0) == "start" {
        print!("starting\n");
    } else if __sh_arg(0) == "stop" {
        print!("stopping\n");
    } else {
        print!("unknown\n");
    }
    std::process::ExitCode::SUCCESS
}
