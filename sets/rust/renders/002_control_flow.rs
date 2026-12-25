use std::sync::Mutex;
use std::cell::Cell;

static __SH_RET: Mutex<String> = Mutex::new(String::new());
fn main() -> std::process::ExitCode {
    let __SHV_i: Cell<i64> = Cell::new(0);
    if std::path::Path::new("file.txt").is_file() {
        print!("File exists\n");
    } else {
        print!("File does not exist\n");
    }
    for __sh_lv1 in [1, 2, 3, 4, 5] {
        __SHV_i.set(__sh_lv1);
        println!("Number: {}", __sh_lv1);
    }
    while __SHV_i.get() < 10 {
        println!("Counter: {}", __SHV_i.get());
        __SHV_i.set(__SHV_i.get() + 1);
    }
    println!("{}", greet("World".to_string()));
    std::process::ExitCode::SUCCESS
}

#[allow(dead_code)]
fn greet(p0: String) -> String {
    let __sh_value = format!("Hello, {}!", p0); *__SH_RET.lock().unwrap() = __sh_value.clone(); let _ = (match (&__sh_value).trim().parse::<i64>() { Ok(n) => (n & 0xff) as i32, Err(_) => 255 });
    return __sh_value;
}
