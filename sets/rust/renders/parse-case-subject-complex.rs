use std::cell::Cell;


fn __sh_capture_rc_argv(argv: &[&str]) -> String {
    if argv.is_empty() { String::new()} else {
    let mut c = std::process::Command::new(argv[0]);
    c.args(&argv[1..]);
    c.stdout(std::process::Stdio::piped());
    c.spawn().map_or(String::new(), |mut ch| ch.wait_with_output().map_or(String::new(), |o| String::from_utf8_lossy(&o.stdout).trim_end_matches('\n').to_string())) }
}

fn main() -> std::process::ExitCode {
    let __SHV___sh2_casesubj_0_: std::cell::RefCell<String> = std::cell::RefCell::new(String::new());
    let __sh_arg = |i: usize| std::env::args().nth(i + 1).unwrap_or_default();
    *__SHV___sh2_casesubj_0_.borrow_mut() = format!("{}-{}", __sh_arg(0), __sh_capture_rc_argv(&["uname", "-s"]));
    if __SHV___sh2_casesubj_0_.borrow().clone() == "regex-Linux" {
        print!("Linux\n");
    } else if __SHV___sh2_casesubj_0_.borrow().clone().starts_with("regex-") {
        println!("Other: {}", __sh_capture_rc_argv(&["uname", "-s"]));
    } else {
        
    }
    std::process::ExitCode::from(0 as u8)
}
