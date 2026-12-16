macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let s = "abcdef".to_string();
    println!("len={}", (s.clone().len() as i64).to_string());
    std::process::ExitCode::SUCCESS
}
