use std::sync::atomic::{AtomicBool, Ordering};

static __SH_ARITH_ERR: AtomicBool = AtomicBool::new(false);

fn __sh_div(a: i64, b: i64) -> i64 {
    if b == 0 { __SH_ARITH_ERR.store(true, Ordering::Relaxed); 0 } else { a / b }
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn __sh_arith_str_norc(v: String) -> String {
    if __SH_ARITH_ERR.swap(false, Ordering::Relaxed) { String::new() } else { v }
}

fn main() -> std::process::ExitCode {
    let a = 0i64;
    let b = 0i64;
    let c = 0i64;
    let d = 0i64;
    let x = __sh_arith_str_norc((__sh_div(a + b,c + d)).to_string());
    print!("x=[{}]\n", x);
    std::process::ExitCode::SUCCESS
}
