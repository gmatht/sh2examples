use std::cell::Cell;

fn main() -> std::process::ExitCode {
    let __SH_RC: Cell<i32> = Cell::new(0);
    let mut __sh_while_ran0 = false;
    let mut __sh_while_last1 = 0;
    loop {
        __sh_while_ran0 = true;
        __SH_RC.set(0);
        { __SH_RC.set(0); __sh_while_last1 = __SH_RC.get(); break; }
    }
    if !__sh_while_ran0 { __SH_RC.set(0); } else { __SH_RC.set(__sh_while_last1); }
    print!("parsed OK\n");
    println!("exit: {}", (0));
    std::process::ExitCode::SUCCESS
}
