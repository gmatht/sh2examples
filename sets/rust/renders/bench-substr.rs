macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let s = "abcdefghi".to_string();
    println!("sub={}", s.chars().skip((2) as usize).take((3) as usize).collect::<String>());
    std::process::ExitCode::SUCCESS
}
