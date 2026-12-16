macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let x = { let __sh_value = std::env::var("foo").unwrap_or_default(); if __sh_value.is_empty() { "bar\nbaz".to_string() } else { __sh_value.to_string() } };
    println!("{}", x);
    std::process::ExitCode::SUCCESS
}
