fn __sh_cutat_last(s: &str, d: &str, head: bool) -> String {
    match s.rfind(d) { Some(i) => if head { s[..i].to_string() } else { s[i + d.len()..].to_string() }, None => s.to_string() }
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    print!("== Advanced parameter expansion ==\n");
    let path = "/tmp/025_param_expansion_file.txt".to_string();
    println!("{}", __sh_cutat_last(&(path.clone()), "/", false));
    println!("{}", __sh_cutat_last(&(path.clone()), "/", true));
    print!("aXXa\n");
    std::process::ExitCode::SUCCESS
}
