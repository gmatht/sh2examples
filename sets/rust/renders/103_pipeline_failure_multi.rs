fn __sh_lines_of(s: &str) -> Vec<String> {
    if s.is_empty() { return Vec::new(); }
    let mut v: Vec<String> = s.split('\n').map(str::to_string).collect();
    if s.ends_with('\n') { v.pop(); }
    v
}

fn main() -> std::process::ExitCode {
    print!("Multi-stage:\n");
    println!("{}", { let __sh_text: String = { let mut __sh_lines: Vec<String> = __sh_lines_of(&("hello world".to_string().chars().map(|__sh_ch| match " ".chars().position(|__sh_from_ch| __sh_from_ch == __sh_ch) { Some(i) => "\n".chars().nth(i.min(0)).unwrap_or(__sh_ch), None => __sh_ch }).collect::<String>())); extern "C" { fn setlocale(cat: i32, loc: *const u8) -> *mut u8; fn strcoll(s1: *const i8, s2: *const i8) -> i32; } unsafe { setlocale(6, b"\0".as_ptr()); } __sh_lines.sort_by(|a, b| unsafe { let ca = std::ffi::CString::new(a.as_bytes()).unwrap_or_default(); let cb = std::ffi::CString::new(b.as_bytes()).unwrap_or_default(); strcoll(ca.as_ptr(), cb.as_ptr()).cmp(&0) });  __sh_lines.join("\n") }; let __sh_num: i64 = 2; let __sh_lines: Vec<&str> = __sh_text.split('\n').collect(); let __sh_count = __sh_lines.len(); if __sh_num <= 0 { String::new() } else { let __sh_stop = (__sh_num as usize).min(__sh_count); __sh_lines[..__sh_stop].join("\n") } });
    print!("done\n");
    std::process::ExitCode::SUCCESS
}
