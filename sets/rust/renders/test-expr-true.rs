macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let var = String::new();
    if var.clone() == "true" {
        print!("it's true\n");
    } else {
    }
    std::process::ExitCode::SUCCESS
}
