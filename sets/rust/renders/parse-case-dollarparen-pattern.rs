

fn __sh_q(s: &str) -> String { format!("'{}'", s.replace('\'', "'\\''")) }

fn __sh_capture_rc(cmd: &str) -> String {
    let mut c = std::process::Command::new("bash");
    c.args(["-c", cmd]).stdout(std::process::Stdio::piped());
    c.spawn().map_or(String::new(), |mut ch| ch.wait_with_output().map_or(String::new(), |o| String::from_utf8_lossy(&o.stdout).trim_end_matches('\n').to_string()))
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let __sh2_casesubj_0_ = __sh_capture_rc(&((&["__docker_to_extglob", &*(std::env::var("subcommands").unwrap_or_default())]).iter().map(|w| __sh_q(w)).collect::<Vec<_>>().join(" ")));
    if __sh2_casesubj_0_.clone() == "foo" {
        print!("bar\n");
    } else {
        
    }
    std::process::ExitCode::from(0 as u8)
}
