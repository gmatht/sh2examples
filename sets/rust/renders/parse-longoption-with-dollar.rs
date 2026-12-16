
use std::cell::Cell;
thread_local! {
static __SH_RC: Cell<i32> = Cell::new(0);
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    #[allow(non_snake_case)] let X = "test";
    { let __sh_buf = {
println!("--x={}", X);
(0) == 0
}; __SH_RC.set(if __sh_buf { 0 } else { 1 }); if !__sh_buf {
        { let __sh_value = "0".to_string(); let _ = "0".to_string(); __sh_value };
        __SH_RC.set(0);
    }
    }
    std::process::ExitCode::from(__SH_RC.get() as u8)
}
