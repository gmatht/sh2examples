#![allow(non_upper_case_globals)]
use std::cell::RefCell;

thread_local! {
static __SHV_cmd: RefCell<String> = const { RefCell::new(String::new()) };
}

fn __sh_exec_child(mut c: std::process::Command) -> i32 {
    let _ = std::io::Write::flush(&mut std::io::stdout());
    c.spawn().map_or(1, |mut ch| ch.wait().map_or(1, |s| s.code().unwrap_or(1)))
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn __sh_spawn_argv(argv: &[&str]) -> i32 {
    if argv.is_empty() { return 0; }
    let mut c = std::process::Command::new(argv[0]);
    c.args(&argv[1..]);
    __sh_exec_child(c)
}

fn main() -> std::process::ExitCode {
    let p = "/usr/local/bin/example".to_string();
    shv!(__SHV_cmd, |v| *v.borrow_mut() = { let __sh_str: String = p.clone().to_string(); let __sh_delim: &str = "/"; match __sh_str.rfind(__sh_delim) { Some(__sh_begin) => __sh_str[__sh_begin + __sh_delim.len()..].to_string(), None => __sh_str } });
    std::process::exit(__sh_spawn_argv(&["echo", &*(shv!(__SHV_cmd, |v| v.borrow().clone()))]));
}
