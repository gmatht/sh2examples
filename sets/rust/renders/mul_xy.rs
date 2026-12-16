use std::sync::{atomic::{AtomicBool, Ordering}, Mutex};

static __SH_ARITH_ERR: AtomicBool = AtomicBool::new(false);

static __SH_RET: Mutex<String> = Mutex::new(String::new());

fn __sh_ret_rc(v: &str) -> i32 {
    match v.trim().parse::<i64>() { Ok(n) => (n & 0xff) as i32, Err(_) => 255 }
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    println!("{}", mul_xy("3".to_string(), "4".to_string()));
    std::process::ExitCode::SUCCESS
}

#[allow(dead_code)]
fn mul_xy(p0: String, p1: String) -> String {
    let x = p0.clone();
    let y = p1.clone();
    let __sh_value = { let __sh_value = ((x.trim().parse::<i64>().unwrap_or(0) * y.trim().parse::<i64>().unwrap_or(0))).to_string(); if __SH_ARITH_ERR.swap(false, Ordering::Relaxed) { String::new() } else { __sh_value } }; *__SH_RET.lock().unwrap() = __sh_value.clone(); let _ = __sh_ret_rc(&__sh_value);
    return __sh_value;
}
