static __SH_ARGV: std::sync::Mutex<Vec<String>> = std::sync::Mutex::new(Vec::new());

fn __sh_arg(i: usize) -> String {
    __SH_ARGV.lock().unwrap().get(i).cloned().unwrap_or_default()
}

fn main() {
    let __sh_case0 = __sh_arg(0);
    if (__sh_case0 == "on") {
        println!("{} {} {} {}", "Please".to_string(), "rerun".to_string(), format!("\\`{}", std::env::args().next().unwrap_or_default()), "on'".to_string());
    } else {
    }
}