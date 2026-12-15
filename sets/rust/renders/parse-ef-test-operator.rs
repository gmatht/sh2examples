use std::cell::Cell;

fn main() -> std::process::ExitCode {
    let __SH_RC: Cell<i32> = Cell::new(0);
    if {
{
    { let __sh_buf = { use std::os::unix::fs::MetadataExt; match (std::fs::metadata(&std::env::var("A").unwrap_or_default()), std::fs::metadata(&std::env::var("B").unwrap_or_default())) { (Ok(__sh_a), Ok(__sh_b)) => __sh_a.dev() == __sh_b.dev() && __sh_a.ino() == __sh_b.ino(), _ => false } }; __SH_RC.set(if __sh_buf { 0 } else { 1 }); __sh_buf };
}
__SH_RC.get() == 0
} {
        print!("same file\n");
    } else {
        __SH_RC.set(0);
    }
    std::process::ExitCode::from(__SH_RC.get() as u8)
}
