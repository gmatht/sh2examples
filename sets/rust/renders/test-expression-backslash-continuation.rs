fn __sh_q(s: &str) -> String { format!("'{}'", s.replace('\'', "'\\''")) }

fn __sh_capture_rc(cmd: &str) -> String {
    let mut c = std::process::Command::new("bash");
    c.args(["-c", cmd]).stdout(std::process::Stdio::piped());
    c.spawn().map_or(String::new(), |mut ch| ch.wait_with_output().map_or(String::new(), |o| String::from_utf8_lossy(&o.stdout).trim_end_matches('\n').to_string()))
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let __sh2_tc0_: String;
    __sh2_tc0_ = __sh_capture_rc(&((&["readlink", &*(std::env::var("FILE").unwrap_or_default())]).iter().map(|w| __sh_q(w)).collect::<Vec<_>>().join(" ")));
    { let __sh_buf = ((!std::fs::symlink_metadata(&std::env::var("FILE").unwrap_or_default()).is_ok_and(|m| m.file_type().is_symlink())) && std::path::Path::new(&std::env::var("FILE").unwrap_or_default()).is_dir()) || (std::fs::symlink_metadata(&std::env::var("FILE").unwrap_or_default()).is_ok_and(|m| m.file_type().is_symlink()) && (__sh2_tc0_.clone() == "target")); let _ = if __sh_buf { 0 } else { 1 }; __sh_buf };
    print!("parsed OK\n");
    std::process::ExitCode::SUCCESS
}
