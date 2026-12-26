fn __sh_capture_rc(cmd: &str) -> (String, i32) {
    let mut c = std::process::Command::new("bash");
    c.arg("-c").arg(cmd);
    c.stdout(std::process::Stdio::piped());
    c.stdin(std::process::Stdio::inherit());
    let mut ch = match c.spawn() { Ok(x) => x, Err(_) => return (String::new(), 1) };
    let mut out = Vec::new();
    if let Some(mut so) = ch.stdout.take() {
        let _ = std::io::Read::read_to_end(&mut so, &mut out);
    }
    let rc = ch.wait().map(|s| s.code().unwrap_or(1)).unwrap_or(1);
    let mut s = String::from_utf8_lossy(&out).to_string();
    while s.ends_with('\n') { s.pop(); }
    (s, rc)
}

fn main() {
    print!("Testing complex string interpolation...\n");
    let message = format!("Hello, {}! Your home is {}", { let __v = std::env::var("USER").unwrap_or_default(); if __v.is_empty() { format!("{}", __sh_capture_rc(&"whoami").0) } else { __v.to_string() } }, { let __v = std::env::var("HOME").unwrap_or_default(); if __v.is_empty() { format!("{}", ("~".to_string(), 0).0) } else { __v.to_string() } });
    println!("{}", message);
}