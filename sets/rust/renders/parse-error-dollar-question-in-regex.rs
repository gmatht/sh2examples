fn __sh_q(s: &str) -> String { format!("'{}'", s.replace('\'', "'\\''")) }

fn __sh_capture_rc(cmd: &str) -> String {
    let mut c = std::process::Command::new("bash");
    c.args(["-c", cmd]).stdout(std::process::Stdio::piped());
    c.spawn().map_or(String::new(), |mut ch| ch.wait_with_output().map_or(String::new(), |o| String::from_utf8_lossy(&o.stdout).trim_end_matches('\n').to_string()))
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let cmd = __sh_capture_rc(&((&["grep", "-E", "^Exec(\\[[^]=]*])?=", &*(std::env::var("file").unwrap_or_default())]).iter().map(|w| __sh_q(w)).collect::<Vec<_>>().join(" ")));
    println!("{}", cmd);
    std::process::ExitCode::SUCCESS
}
