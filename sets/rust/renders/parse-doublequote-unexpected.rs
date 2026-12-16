macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let _ = "--branch=<newname> ".to_string();
    print!("OPTIONS_SPEC=[--branch=<newname> ]\n");
    std::process::ExitCode::SUCCESS
}
