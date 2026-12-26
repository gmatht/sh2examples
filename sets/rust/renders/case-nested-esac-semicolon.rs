static __SH_ARGV: std::sync::Mutex<Vec<String>> = std::sync::Mutex::new(Vec::new());

fn __sh_arg(i: usize) -> String {
    __SH_ARGV.lock().unwrap().get(i).cloned().unwrap_or_default()
}

fn main() {
    let __sh_case0 = __sh_arg(0);
    if (__sh_case0 == "a") {
        let __sh_case1 = __sh_arg(1);
        if (__sh_case1 == "x") {
            print!("x\n");
        } else {
        }
    } else if ((__sh_case0 == "b")) {
        print!("b\n");
    } else {
    }
}