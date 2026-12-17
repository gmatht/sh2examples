fn main() -> std::process::ExitCode {
    let relative = {if (&["readlink", "-f", "/usr/bin/corepack"]).is_empty() { String::new()} else { let mut c = std::process::Command::new((&["readlink", "-f", "/usr/bin/corepack"])[0]);
    c.args(&(&["readlink", "-f", "/usr/bin/corepack"])[1..]);
    c.stdout(std::process::Stdio::piped());
    c.spawn().map_or(String::new(), |mut ch| ch.wait_with_output().map_or(String::new(), |o| String::from_utf8_lossy(&o.stdout).trim_end_matches('\n').to_string())) }};
    println!("Corepack resolves to: {}", relative);
    std::process::ExitCode::SUCCESS
}
