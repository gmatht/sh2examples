use std::sync::{atomic::{AtomicBool, Ordering}, Mutex};

use std::cell::Cell;
thread_local! {
static __SH_RC: Cell<i32> = Cell::new(0);
}

thread_local! { static __SH_OUTFILE_TL: std::cell::RefCell<Option<std::fs::File>> = const { std::cell::RefCell::new(None) }; }

static __SH_ARITH_WORD_FAIL: AtomicBool = AtomicBool::new(false);

fn __sh_sink(b: &[u8]) {
    if __SH_OUTFILE_TL.with(|v| v.borrow_mut().as_mut().is_some_and(|f| { let _ = std::io::Write::write_all(f, b); true })) { return; }
    let _ = std::io::Write::write_all(&mut std::io::stdout(), b);
}

fn main() -> std::process::ExitCode {
    { let __sh_buf = { let __sh_res = std::env::set_current_dir("/tmp"); __sh_res.is_ok() }; __SH_RC.set(if __sh_buf { 0 } else { 1 }); if !__sh_buf {
        { let __sh_operand: Vec<String> = vec!["Could not cd".to_string()]; die(&__sh_operand); }
    }
    }
    std::process::ExitCode::from(__SH_RC.get() as u8)
}

#[allow(dead_code)]
fn die(__argv: &[String]) {
    {
        let __oldout = __SH_OUTFILE_TL.with(|v| v.borrow_mut().take());
        __SH_OUTFILE_TL.with(|v| *v.borrow_mut() = Some(std::fs::File::create("/dev/null").unwrap_or_else(|_| std::fs::File::open("/dev/null").unwrap())));
        {if !__SH_ARITH_WORD_FAIL.swap(false, Ordering::Relaxed){__sh_sink((__argv.to_vec().join(" ")).as_bytes());__sh_sink(b"\n");}};
        __SH_RC.set(0);
        __SH_OUTFILE_TL.with(|v| *v.borrow_mut() = __oldout);
    }
    {}
    std::process::exit(1);
}
