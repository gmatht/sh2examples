use std::sync::Mutex;

use std::cell::Cell;
thread_local! {
static __SH_RC: Cell<i32> = Cell::new(0);
}

static __SH_RET: Mutex<String> = Mutex::new(String::new());

fn __sh_ret_rc(v: &str) -> i32 {
    match v.trim().parse::<i64>() { Ok(n) => (n & 0xff) as i32, Err(_) => 255 }
}

fn main() -> std::process::ExitCode {
    println!("{}", exitScript());
    println!("exit: {}", (0));
    std::process::ExitCode::SUCCESS
}

#[allow(non_snake_case, dead_code)]
fn exitScript() -> String {
    let __sh_value = "called exitScript".to_string(); *__SH_RET.lock().unwrap() = __sh_value.clone(); __SH_RC.set(__sh_ret_rc(&__sh_value));
    return __sh_value;
}
