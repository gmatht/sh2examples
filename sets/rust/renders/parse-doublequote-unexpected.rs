fn main() -> std::process::ExitCode {
    let _ = "--branch=<newname> ".to_string();
    print!("OPTIONS_SPEC=[--branch=<newname> ]\n");
    std::process::ExitCode::SUCCESS
}
