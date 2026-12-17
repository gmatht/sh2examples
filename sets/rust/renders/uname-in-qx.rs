fn main() -> std::process::ExitCode {
    let system = {if (&["uname", "-s"]).is_empty() { String::new()} else { let mut c = std::process::Command::new((&["uname", "-s"])[0]);
    c.args(&(&["uname", "-s"])[1..]);
    c.stdout(std::process::Stdio::piped());
    c.spawn().map_or(String::new(), |mut ch| ch.wait_with_output().map_or(String::new(), |o| String::from_utf8_lossy(&o.stdout).trim_end_matches('\n').to_string())) }};
    println!("{}", system);
    std::process::ExitCode::SUCCESS
}
