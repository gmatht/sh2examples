fn __sh_capture_rc(cmd: &str) -> String {
    let mut c = std::process::Command::new("bash");
    c.args(["-c", cmd]).stdout(std::process::Stdio::piped());
    c.spawn().map_or(String::new(), |mut ch| ch.wait_with_output().map_or(String::new(), |o| String::from_utf8_lossy(&o.stdout).trim_end_matches('\n').to_string()))
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    #[allow(non_snake_case)] let LIBSSL = __sh_capture_rc(&format!("{} 2>&{}", "'dpkg-query' '-f' '${db:Status-Abbrev}\\t${binary:Package}\\n' '-W' 'libssl1.0.?'", "1"));
    println!("{}", LIBSSL);
    std::process::ExitCode::SUCCESS
}
