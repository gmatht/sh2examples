use std::sync::atomic::Ordering;

static __SH_RC: std::sync::atomic::AtomicI32 = std::sync::atomic::AtomicI32::new(0);
static __SH_ARGV: std::sync::Mutex<Vec<String>> = std::sync::Mutex::new(Vec::new());

fn __sh_arg(i: usize) -> String {
    __SH_ARGV.lock().unwrap().get(i).cloned().unwrap_or_default()
}

fn main() {
    println!("{}", format!("Invalid configuration `{}\\': more than four components", __sh_arg(0)));
    std::process::exit(1);
    std::process::exit(__SH_RC.load(Ordering::SeqCst));
}