use std::sync::atomic::Ordering;

static __SH_RC: std::sync::atomic::AtomicI32 = std::sync::atomic::AtomicI32::new(0);
static __SH_ARGV: std::sync::Mutex<Vec<String>> = std::sync::Mutex::new(Vec::new());

fn __sh_arg(i: usize) -> String {
    __SH_ARGV.lock().unwrap().get(i).cloned().unwrap_or_default()
}

fn main() {
    let __sh_case0 = __sh_arg(0);
    if (__sh_case0 == "foo") {
        __SH_RC.store(0, Ordering::SeqCst); return;
    } else if ((__sh_case0 == "bar")) {
        return;
    } else if true {
        print!("unknown\n");
    } else {
        __SH_RC.store(0, Ordering::SeqCst);
    }
    std::process::exit(__SH_RC.load(Ordering::SeqCst));
}