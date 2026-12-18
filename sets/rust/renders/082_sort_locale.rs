fn __sh_lines_of(s: &str) -> Vec<String> {
    if s.is_empty() { return Vec::new(); }
    let mut v: Vec<String> = s.split('\n').map(str::to_string).collect();
    if s.ends_with('\n') { v.pop(); }
    v
}

fn main() -> std::process::ExitCode {
    println!("{}", { let mut __sh_lines: Vec<String> = __sh_lines_of(&("c\na\nb".to_string())); extern "C" { fn setlocale(cat: i32, loc: *const u8) -> *mut u8; fn strcoll(s1: *const i8, s2: *const i8) -> i32; } unsafe { setlocale(6, b"\0".as_ptr()); } __sh_lines.sort_by(|a, b| unsafe { let ca = std::ffi::CString::new(a.as_bytes()).unwrap_or_default(); let cb = std::ffi::CString::new(b.as_bytes()).unwrap_or_default(); strcoll(ca.as_ptr(), cb.as_ptr()).cmp(&0) });  __sh_lines.join("\n") });
    println!("exit: {}", ((0) as i32));
    std::process::ExitCode::SUCCESS
}
