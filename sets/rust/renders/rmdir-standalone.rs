fn main() -> std::process::ExitCode {
    print!("rmdir /tmp/emptydir\n");
    println!("exit: {}", (0));
    std::process::ExitCode::SUCCESS
}
