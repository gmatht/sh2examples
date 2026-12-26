static __SH_ARGV: std::sync::Mutex<Vec<String>> = std::sync::Mutex::new(Vec::new());

fn __sh_arg(i: usize) -> String {
    __SH_ARGV.lock().unwrap().get(i).cloned().unwrap_or_default()
}

fn main() {
    let __sh_case0 = __sh_arg(0);
    if (__sh_case0 == "start") {
        print!("Starting...\n");
        let __sh_case1 = __sh_arg(1);
        if (__sh_case1 == "fast") {
            print!("Fast start\n");
        } else if ((__sh_case1 == "slow")) {
            print!("Slow start\n");
        } else {
        }
    } else if ((__sh_case0 == "stop")) {
        print!("Stopping...\n");
    } else if ((__sh_case0 == "restart")) {
        print!("Restarting...\n");
        let __sh_case2 = __sh_arg(1);
        if (__sh_case2 == "soft") {
            print!("Soft restart\n");
        } else if ((__sh_case2 == "hard")) {
            print!("Hard restart\n");
        } else {
        }
    } else {
    }
}