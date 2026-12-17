fn __sh_cutat(s: &str, d: &str, head: bool) -> String {
    match s.find(d) { Some(i) => if head { s[..i].to_string() } else { s[i + d.len()..].to_string() }, None => s.to_string() }
}

fn main() -> std::process::ExitCode {
    let path = "/usr/local/bin".to_string();
    println!("{}", __sh_cutat(&(path.clone()), "/", true));
    println!("{}", __sh_cutat(&(path.clone()), "/", false));
    std::process::ExitCode::SUCCESS
}
