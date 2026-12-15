fn main() -> std::process::ExitCode {
    let __sh_arg = |i: usize| std::env::args().nth(i + 1).unwrap_or_default();
    if __sh_arg(0) == "on" {
        println!("{} {} {} {}", "Please", "rerun", format!("\\`{}", std::env::args().next().unwrap_or_default()), "on'");
    } else {
    }
    std::process::ExitCode::SUCCESS
}
