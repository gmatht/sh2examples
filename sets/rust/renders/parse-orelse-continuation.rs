use std::cell::Cell;

fn main() -> std::process::ExitCode {
    let __SH_RC: Cell<i32> = Cell::new(0);
    { let __sh_buf = { let __sh_res = std::env::set_current_dir("/nonexistent/path"); __sh_res.is_ok() }; __SH_RC.set(if __sh_buf { 0 } else { 1 }); if !__sh_buf {
        print!("fallback\n");
        __SH_RC.set(0);
    }
    }
    println!("exit: {}", __SH_RC.get());
    std::process::ExitCode::SUCCESS
}
