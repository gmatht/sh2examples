use std::cell::Cell;

fn main() -> std::process::ExitCode {
    let __SH_RC: Cell<i32> = Cell::new(0);
    { let __sh_buf = { match std::fs::metadata("/tmp/walrus_f") { Ok(__sh_m) => match (__sh_m.modified(), __sh_m.accessed()) { (Ok(__sh_mt), Ok(__sh_at)) => __sh_mt > __sh_at, _ => false }, Err(_) => false } } && {
print!("modified\n");
(0) == 0
}; __SH_RC.set(if __sh_buf { 0 } else { 1 }); if !__sh_buf {
        print!("not_modified\n");
        __SH_RC.set(0);
    }
    }
    std::process::ExitCode::from(__SH_RC.get() as u8)
}
