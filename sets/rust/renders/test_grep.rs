
use std::cell::Cell;
thread_local! {
static __SH_RC: Cell<i32> = Cell::new(0);
}

thread_local! { #[allow(non_upper_case_globals)] static __SHV_result: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }

fn __sh_capture_rc_argv(argv: &[&str]) -> (String, i32) {
    if argv.is_empty() { (String::new(), 0)} else {
    let mut c = std::process::Command::new(argv[0]);
    c.args(&argv[1..]);
    c.stdout(std::process::Stdio::piped());
    c.spawn().map_or((String::new(), 1), |mut ch| ch.wait_with_output().map_or((String::new(), 1), |o| (String::from_utf8_lossy(&o.stdout).trim_end_matches('\n').to_string(), o.status.code().unwrap_or(1)))) }
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    shv!(__SHV_result, |v| *v.borrow_mut() = { let (__sh_ch, __sh_res) = __sh_capture_rc_argv(&["grep", "pattern", "file.txt"]); __SH_RC.set(__sh_res); __sh_ch });
    println!("exit: {}", __SH_RC.get());
    std::process::ExitCode::SUCCESS
}
