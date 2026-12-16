fn __sh_cutat(s: &str, d: &str, head: bool) -> String {
    match s.find(d) { Some(i) => if head { s[..i].to_string() } else { s[i + d.len()..].to_string() }, None => s.to_string() }
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    #[allow(non_snake_case)] let A = __sh_cutat(&(std::env::var("B").unwrap_or_default()), ".", true);
    #[allow(non_snake_case)] let C = __sh_cutat(&(std::env::var("D").unwrap_or_default()), "_", false);
    println!("{} {}", A, C);
    std::process::ExitCode::SUCCESS
}
