macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let __sh_argv = || -> Vec<String> { std::env::args().skip(1).collect() };
    let opts = { let __sh_value = __sh_argv().join(" "); if __sh_value.is_empty() { "--help".to_string() } else { __sh_value.to_string() } };
    println!("{}", opts);
    std::process::ExitCode::SUCCESS
}
