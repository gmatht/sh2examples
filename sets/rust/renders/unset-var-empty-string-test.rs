macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let never_set2 = String::new();
    if std::env::var("never_set").unwrap_or_default() == "" {
        print!("unset-is-empty\n");
    } else {
        print!("unset-not-empty\n");
    }
    if never_set2.clone() == "" {
        print!("zero-len\n");
    } else {
    }
    std::process::ExitCode::SUCCESS
}
