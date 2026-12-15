static __SH_ARGV: std::sync::Mutex<Vec<String>> = std::sync::Mutex::new(Vec::new());

fn __sh_arg(i: usize) -> String {
    __SH_ARGV.lock().unwrap().get(i).cloned().unwrap_or_default()
}

fn main() -> std::process::ExitCode {
    *__SH_ARGV.lock().unwrap() = std::env::args().skip(1).collect();
    let __sh_newargv = [vec![__sh_arg(0)], vec![std::env::var("tempfile").unwrap_or_default()], __SH_ARGV.lock().unwrap().clone().get(2..).unwrap_or(&[]).to_vec()].concat(); *__SH_ARGV.lock().unwrap() = __sh_newargv;
    { let __sh_w = [__SH_ARGV.lock().unwrap().clone()].concat(); if !__sh_w.is_empty() { print!("{}", __sh_w.join(" ")); } println!(); }
    std::process::ExitCode::SUCCESS
}
