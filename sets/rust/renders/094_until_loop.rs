use std::sync::atomic::Ordering;

static __SH_RC: std::sync::atomic::AtomicI32 = std::sync::atomic::AtomicI32::new(0);

fn main() {
    let mut count = 3;
    __SH_RC.store(0, Ordering::SeqCst);
    let mut __sh_while_ran0 = false;
    let mut __sh_while_last1 = 0;
    while !(count == 0) {
        __sh_while_ran0 = true;
        println!("{}", format!("count={}", count));
        count = count - 1;
        __SH_RC.store(0, Ordering::SeqCst);
        __sh_while_last1 = __SH_RC.load(Ordering::SeqCst);
    }
    if !__sh_while_ran0 { __SH_RC.store(0, Ordering::SeqCst); } else { __SH_RC.store(__sh_while_last1, Ordering::SeqCst); }
    std::process::exit(__SH_RC.load(Ordering::SeqCst));
}