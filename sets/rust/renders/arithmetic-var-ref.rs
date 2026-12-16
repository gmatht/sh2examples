macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let var = 0i64;
    println!("{}", (var + 1));
    std::process::ExitCode::SUCCESS
}
