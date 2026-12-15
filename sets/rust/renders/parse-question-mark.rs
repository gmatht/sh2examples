

fn main() -> std::process::ExitCode {
    if 0.to_string().trim().parse::<i64>().unwrap_or(0) == 0 {
        print!("success\n");
    } else {
    }
    std::process::ExitCode::SUCCESS
}
