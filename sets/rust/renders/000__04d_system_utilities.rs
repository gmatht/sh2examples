fn __sh_capture_rc_argv(argv: &[&str]) -> String {
    if argv.is_empty() { String::new()} else {
    let mut c = std::process::Command::new(argv[0]);
    c.args(&argv[1..]);
    c.stdout(std::process::Stdio::piped());
    c.spawn().map_or(String::new(), |mut ch| ch.wait_with_output().map_or(String::new(), |o| String::from_utf8_lossy(&o.stdout).trim_end_matches('\n').to_string())) }
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    print!("=== System Utilities ===\n");
    let formatted_date = __sh_capture_rc_argv(&["date", "+%Y-%m-%d"]);
    println!("Formatted date: {}", formatted_date);
    println!("Sleeping for {} seconds...", "1");
    std::thread::sleep(std::time::Duration::from_secs_f64(("1").trim().parse::<f64>().unwrap_or(0.0).max(0.0)));
    print!("Yes command result:\n");
    print!(r#"Hello
Hello
Hello
"#);
    print!("=== System Utilities Complete ===\n");
    std::process::ExitCode::SUCCESS
}
