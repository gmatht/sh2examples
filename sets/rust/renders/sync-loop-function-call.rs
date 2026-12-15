use std::sync::Mutex;
use std::cell::Cell;

thread_local! {
static __SH_RC: Cell<i32> = Cell::new(0);
}

static __SH_RET: Mutex<String> = Mutex::new(String::new());

thread_local! { #[allow(non_upper_case_globals)] static __SHV_i: Cell<i64> = const { Cell::new(0) }; }

fn __sh_split_words(s: &str) -> Vec<String> {
    s.split(|c: char| c == ' ' || c == '\t' || c == '\n').filter(|w| !w.is_empty()).map(str::to_string).collect()
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    shv!(__SHV_i, |v| v.set(0));
    let mut __sh_while_ran0 = false;
    let mut __sh_while_last1 = 0;
    while shv!(__SHV_i, |v| v.get()) < 5 {
        __sh_while_ran0 = true;
        println!("{}", f((__sh_split_words(&shv!(__SHV_i, |v| v.get()).to_string())).join(" ").trim().parse::<i64>().unwrap_or(0)));
        shv!(__SHV_i, |v| v.set(shv!(__SHV_i, |v| v.get()) + 1));
        __sh_while_last1 = (0);
    }
    if !__sh_while_ran0 { __SH_RC.set(0); } else { __SH_RC.set(__sh_while_last1); }
    std::process::ExitCode::from(__SH_RC.get() as u8)
}

#[allow(dead_code)]
fn f(p0: i64) -> String {
    let __sh_value = (p0 + p0).to_string(); *__SH_RET.lock().unwrap() = __sh_value.clone(); __SH_RC.set((match (&__sh_value).trim().parse::<i64>() { Ok(n) => (n & 0xff) as i32, Err(_) => 255 }));
    return __sh_value;
}
