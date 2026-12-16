fn __sh_q(s: &str) -> String { format!("'{}'", s.replace('\'', "'\\''")) }

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let _ = "/path/to/file".to_string();
    if !{
let __sh_v0 = {let mut c = std::process::Command::new("bash");
c.args(["-c", &format!("{} > {}", format!("{} < {}", "'command'", __sh_q(&format!("{}.new", "/path/to/file"))), __sh_q(&format!("{}.neww", "/path/to/file")))]);
let _ = std::io::Write::flush(&mut std::io::stdout());
(c).spawn().map_or(1, |mut ch| ch.wait().map_or(1, |s| s.code().unwrap_or(1)))};
(__sh_v0) == 0
} {
        print!("failed\n");
    } else {
    }
    print!("DEST=[/path/to/file]\n");
    std::process::ExitCode::SUCCESS
}
