macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    #[allow(non_snake_case)] let ENV = "".to_string();
    std::env::set_var("ENV", "");
    print!("ENV=[{}]\n", ENV);
    std::process::ExitCode::SUCCESS
}
