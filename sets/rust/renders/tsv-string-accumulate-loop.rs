macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let mut tsv = "".to_string();
    for i in [1, 2, 3, 4, 5] {
        tsv = format!("{}{},", tsv, i);
    }
    println!("{}", tsv);
    std::process::ExitCode::SUCCESS
}
