static __SH_ARGV: std::sync::Mutex<Vec<String>> = std::sync::Mutex::new(Vec::new());

fn __sh_arg(i: usize) -> String {
    __SH_ARGV.lock().unwrap().get(i).cloned().unwrap_or_default()
}

fn main() {
    print!("Testing simple case patterns...\n");
    let __sh_case0 = __sh_arg(0);
    if (__sh_case0 == "test") {
        print!("Matched test\n");
    } else if true {
        print!("Default case\n");
    } else {
    }
}