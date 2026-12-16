macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let _ = "--help --version ".to_string();
    print!("OPTIONS_SPEC=[--help --version ]\n");
    std::process::ExitCode::SUCCESS
}
