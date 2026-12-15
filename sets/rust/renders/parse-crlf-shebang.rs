fn main() -> std::process::ExitCode {
    print!("hello\r\n");
    println!("exit: {}", (0));
    std::process::ExitCode::SUCCESS
}
