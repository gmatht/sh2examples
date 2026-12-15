use std::cell::Cell;


fn __sh_spawn(cmd: &str) -> i32 {
    let mut c = std::process::Command::new("bash");
    c.args(["-c", cmd]);
    let _ = std::io::Write::flush(&mut std::io::stdout()); (c).spawn().map_or(1, |mut ch| ch.wait().map_or(1, |s| s.code().unwrap_or(1)))
}

fn main() -> std::process::ExitCode {
    let __SHV_x: Cell<i64> = Cell::new(0);
    __SHV_x.set(42);
    std::process::ExitCode::from((__sh_spawn(&format!("echo \"The answer is {}\"", __SHV_x.get().to_string()))) as u8)
}
