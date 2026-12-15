use std::sync::Mutex;


fn main() -> std::process::ExitCode {
    { let __sh_c = format!("hello world\nthis line is not terminated\n\necho \"done: {}\"\n", 0.to_string()); let _ = std::io::Write::write_all(&mut std::io::stdout(), __sh_c.as_bytes()); }
    std::process::ExitCode::from((0) as u8)
}
