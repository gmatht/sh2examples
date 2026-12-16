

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
    let __sh2_tc0_: String;
    __sh2_tc0_ = __sh_capture_rc_argv(&["apt-cache", "--names-only", "search", "^libssl"]);
    if __sh2_tc0_.clone().is_empty() {
        print!("not found\n");
    } else {
        
    }
    std::process::ExitCode::from(0 as u8)
}
