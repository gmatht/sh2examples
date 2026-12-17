fn main() -> std::process::ExitCode {
    let _ = "--help --version ".to_string();
    print!("OPTIONS_SPEC=[--help --version ]\n");
    std::process::ExitCode::SUCCESS
}
