macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let name: String;
    print!("hi 42\n");
    print!("a\tb\n");
    name = format!("{}-{}", "foo", "bar");
    println!("name={}", name);
    std::process::ExitCode::SUCCESS
}
