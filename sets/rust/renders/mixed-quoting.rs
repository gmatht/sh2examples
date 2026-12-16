macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let x = format!("{}/file", std::env::var("HOME").unwrap_or_default());
    let _ = "literal string".to_string();
    let z = format!("{} with {} and {}ext", x, "literal string", x);
    println!("{}", z);
    print!("y=[literal string]\n");
    print!("x=[{}]\n", x);
    std::process::ExitCode::SUCCESS
}
