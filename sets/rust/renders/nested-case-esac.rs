fn main() -> std::process::ExitCode {
    let __sh_arg = |i: usize| std::env::args().nth(i + 1).unwrap_or_default();
    if __sh_arg(0) == "start" {
        print!("Starting...\n");
        if __sh_arg(1) == "fast" {
            print!("Fast start\n");
        } else if __sh_arg(1) == "slow" {
            print!("Slow start\n");
        } else {
        }
    } else if __sh_arg(0) == "stop" {
        print!("Stopping...\n");
    } else if __sh_arg(0) == "restart" {
        print!("Restarting...\n");
        if __sh_arg(1) == "soft" {
            print!("Soft restart\n");
        } else if __sh_arg(1) == "hard" {
            print!("Hard restart\n");
        } else {
        }
    } else {
    }
    std::process::ExitCode::SUCCESS
}
