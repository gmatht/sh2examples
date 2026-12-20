fn main() -> std::process::ExitCode {
    for lang in ["cs", "de", "es", "fi", "fr"] {
        println!("{}", lang);
    }
    std::process::ExitCode::SUCCESS
}
