macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let _ = 9;
    let _ = 4;
    let c = 13;
    print!("a=[{}]\n", 9);
    print!("b=[{}]\n", 4);
    print!("c=[{}]\n", c);
    println!("{}", (13 + c));
    std::process::ExitCode::SUCCESS
}
