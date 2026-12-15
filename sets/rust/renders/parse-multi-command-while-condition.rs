use std::cell::Cell;

fn main() -> std::process::ExitCode {
    let __SH_RC: Cell<i32> = Cell::new(0);
    let mut __sh_while_ran0 = false;
    let mut __sh_while_last1 = 0;
    while {
print!("checking...\n");
{ let __sh_buf = std::path::Path::new("/tmp/somefile").is_file(); __SH_RC.set(if __sh_buf { 0 } else { 1 }); __sh_buf };
__SH_RC.get() == 0
} {
        __sh_while_ran0 = true;
        print!("file exists\n");
        __sh_while_last1 = (0);
        break;
    }
    if !__sh_while_ran0 { __SH_RC.set(0); } else { __SH_RC.set(__sh_while_last1); }
    println!("exit: {}", __SH_RC.get());
    std::process::ExitCode::SUCCESS
}
