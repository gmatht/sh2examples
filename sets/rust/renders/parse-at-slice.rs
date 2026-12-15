fn main() -> std::process::ExitCode {
    let __SH_ARGV: std::sync::Mutex<Vec<String>> = std::sync::Mutex::new(Vec::new());
    *__SH_ARGV.lock().unwrap() = std::env::args().skip(1).collect();
    let __sh_newargv = vec!["a".to_string(), "b".to_string(), "c".to_string(), "d".to_string()]; *__SH_ARGV.lock().unwrap() = __sh_newargv;
    { let __sh_w = [__SH_ARGV.lock().unwrap().clone().get(2..).unwrap_or(&[]).to_vec()].concat(); if !__sh_w.is_empty() { print!("{}", __sh_w.join(" ")); } println!(); }
    std::process::ExitCode::SUCCESS
}
