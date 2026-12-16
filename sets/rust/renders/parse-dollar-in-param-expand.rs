macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let x = format!("{}extra", std::env::var("y").unwrap_or_default());
    println!("{}", x);
    std::process::ExitCode::SUCCESS
}
