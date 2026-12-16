macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    #[allow(non_snake_case)] let mut UMASK = String::new();
    UMASK = { let __sh_value = UMASK.clone(); if __sh_value.is_empty() { "0640".to_string() } else { __sh_value.to_string() } };
    println!("{}", UMASK);
    std::process::ExitCode::SUCCESS
}
