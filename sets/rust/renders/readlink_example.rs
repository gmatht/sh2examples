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
    let target = __sh_capture_rc_argv(&["readlink", "-f", "/usr/bin/vi"]);
    println!("vi resolves to: {}", target);
    let target2 = __sh_capture_rc_argv(&["readlink", "-f", "/usr/bin/python3"]);
    println!("python3 resolves to: {}", target2);
    std::process::ExitCode::SUCCESS
}
