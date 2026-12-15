fn main() -> std::process::ExitCode {
    if std::env::var("needop").unwrap_or_default() == "" {
        print!("empty\n");
    } else {
    }
    std::process::ExitCode::SUCCESS
}
