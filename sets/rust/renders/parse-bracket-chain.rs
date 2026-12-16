macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    #[allow(non_snake_case)] let VAR1 = String::new();
    #[allow(non_snake_case)] let VAR2 = String::new();
    if (VAR1.clone() == "") && (VAR2.clone() == "") {
        print!("Both empty\n");
    } else {
    }
    std::process::ExitCode::SUCCESS
}
