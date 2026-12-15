fn main() -> std::process::ExitCode {
    print!("0xDEADBEEF\n");
    println!("exit: {}", (0));
    std::process::ExitCode::SUCCESS
}
