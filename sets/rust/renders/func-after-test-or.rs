use std::sync::Mutex;

use std::cell::Cell;
thread_local! {
static __SH_RC: Cell<i32> = Cell::new(0);
}

static __SH_RET: Mutex<String> = Mutex::new(String::new());

fn main() -> std::process::ExitCode {
    #[allow(non_snake_case)] let VAR = String::new();
    { let __sh_buf = VAR.clone() != "";  if !__sh_buf {
        { let __sh_value = "default".to_string(); let _ = "default".to_string(); __sh_value };
    }
    }
    println!("{}", my_func());
    std::process::ExitCode::SUCCESS
}

#[allow(dead_code)]
fn my_func() -> String {
    let __sh_value = "hello".to_string(); *__SH_RET.lock().unwrap() = __sh_value.clone(); __SH_RC.set((match (&__sh_value).trim().parse::<i64>() { Ok(n) => (n & 0xff) as i32, Err(_) => 255 }));
    return __sh_value;
}
