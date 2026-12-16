macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let _ = 5;
    let _ = 10;
    if "5".to_string() > "10".to_string() {
        print!("a > b\n");
    } else {
    }
    print!("a=[5]\n");
    print!("b=[10]\n");
    std::process::ExitCode::SUCCESS
}
