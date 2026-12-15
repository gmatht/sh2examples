static __SH_ARGV: std::sync::Mutex<Vec<String>> = std::sync::Mutex::new(Vec::new());

fn __sh_arg(i: usize) -> String {
    __SH_ARGV.lock().unwrap().get(i).cloned().unwrap_or_default()
}

fn main() -> std::process::ExitCode {
    *__SH_ARGV.lock().unwrap() = std::env::args().skip(1).collect();
    if __sh_arg(0) == "start" {
        { let mut __sh_value = __SH_ARGV.lock().unwrap(); let __sh_num = (1).min(__sh_value.len() as i64) as usize; __sh_value.drain(0..__sh_num); }
    } else if __sh_arg(0) == "stop" {
        let __sh_newargv = vec!["stopped".to_string()]; *__SH_ARGV.lock().unwrap() = __sh_newargv;
    } else if __sh_arg(0) == "check" {
        print!("checking\n");
    } else {
        print!("unknown\n");
    }
    std::process::ExitCode::SUCCESS
}
