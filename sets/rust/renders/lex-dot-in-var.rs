

fn __sh_q(s: &str) -> String { format!("'{}'", s.replace('\'', "'\\''")) }

fn __sh_spawn(cmd: &str) -> i32 {
    let mut c = std::process::Command::new("bash");
    c.args(["-c", cmd]);
    let _ = std::io::Write::flush(&mut std::io::stdout()); (c).spawn().map_or(1, |mut ch| ch.wait().map_or(1, |s| s.code().unwrap_or(1)))
}

fn main() -> std::process::ExitCode {
    if !{
(__sh_spawn(&format!("{} > {}", format!("{} < {}", "'command'", __sh_q(&format!("{}.new", std::env::var("DEST").unwrap_or_default()))), __sh_q(&format!("{}.neww", std::env::var("DEST").unwrap_or_default()))))) == 0
} {
        print!("failed\n");
    } else {
        
    }
    std::process::ExitCode::from(0 as u8)
}
