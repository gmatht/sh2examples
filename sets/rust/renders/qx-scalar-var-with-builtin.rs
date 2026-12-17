fn main() -> std::process::ExitCode {
    let result = {if (&["sed", "-n", "1p", "/some/file"]).is_empty() { String::new()} else { let mut c = std::process::Command::new((&["sed", "-n", "1p", "/some/file"])[0]);
    c.args(&(&["sed", "-n", "1p", "/some/file"])[1..]);
    c.stdout(std::process::Stdio::piped());
    c.spawn().map_or(String::new(), |mut ch| ch.wait_with_output().map_or(String::new(), |o| String::from_utf8_lossy(&o.stdout).trim_end_matches('\n').to_string())) }};
    println!("{}", result);
    std::process::ExitCode::SUCCESS
}
