
use std::cell::Cell;
thread_local! {
static __SH_RC: Cell<i32> = Cell::new(0);
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let __sh2_tc0_: String;
    __sh2_tc0_ = "hello".to_string();
    { let __sh_buf = !__sh2_tc0_.clone().is_empty(); __SH_RC.set(if __sh_buf { 0 } else { 1 }); if __sh_buf {
        print!("non-empty\n");
        __SH_RC.set(0);
    }
    }
    std::process::ExitCode::from(__SH_RC.get() as u8)
}
