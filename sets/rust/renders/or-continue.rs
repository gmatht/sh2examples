use std::cell::Cell;

fn main() -> std::process::ExitCode {
    let __SH_RC: Cell<i32> = Cell::new(0);
    for i in [1, 2, 3] {
        { let __sh_buf = i == 2; __SH_RC.set(if __sh_buf { 0 } else { 1 }); if !__sh_buf {
            __SH_RC.set(0);
            continue;
        }
        }
        println!("{}", i);
        __SH_RC.set(0);
    }
    std::process::ExitCode::from(__SH_RC.get() as u8)
}
