use std::cell::Cell;

fn main() -> std::process::ExitCode {
    let __SH_RC: Cell<i32> = Cell::new(0);
    { let __sh_buf = { use std::os::unix::fs::MetadataExt; match (std::fs::metadata("/path"), std::fs::metadata("/other")) { (Ok(__sh_a), Ok(__sh_b)) => __sh_a.dev() == __sh_b.dev() && __sh_a.ino() == __sh_b.ino(), _ => false } }; __SH_RC.set(if __sh_buf { 0 } else { 1 }); if __sh_buf {
        print!("same\n");
        __SH_RC.set(0);
    }
    }
    println!("exit: {}", __SH_RC.get());
    std::process::ExitCode::SUCCESS
}
