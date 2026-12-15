use std::cell::Cell;

fn main() -> std::process::ExitCode {
    let __SH_RC: Cell<i32> = Cell::new(0);
    let mut __sh_while_ran0 = false;
    let mut __sh_while_last1 = 0;
    while !{
{
    let _ = { let _ = {
{ let mut __sh_field = std::fs::OpenOptions::new().append(true).create(true).open("/tmp/parse_error_block_test").unwrap_or_else(|_| { let f = std::fs::File::open("/dev/null").unwrap(); f }); use std::io::Write; let _ = __sh_field.write_all("".as_bytes()); }
(0) == 0
}; String::new() };
    __SH_RC.set(0);
}
__SH_RC.get() == 0
} {
        __sh_while_ran0 = true;
        print!("waiting\n");
        __sh_while_last1 = (0);
    }
    if !__sh_while_ran0 { __SH_RC.set(0); } else { __SH_RC.set(__sh_while_last1); }
    println!("exit: {}", __SH_RC.get());
    std::process::ExitCode::SUCCESS
}
