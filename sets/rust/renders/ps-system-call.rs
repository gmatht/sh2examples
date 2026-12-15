

fn main() -> std::process::ExitCode {
    if {
let __sh_v0 = {let mut c = std::process::Command::new("bash");
c.args(["-c", &format!("{} 2>&{}", format!("{} > {}", "'ps' '-C' 'apt-get,apt,dpkg'", (format!("'{}'", ("/dev/null").replace('\'', "'\\''")))), 1)]);
let _ = std::io::Write::flush(&mut std::io::stdout());
(c).spawn().map_or(1, |mut ch| ch.wait().map_or(1, |s| s.code().unwrap_or(1)))};
(__sh_v0) == 0
} {
        print!("Package manager running\n");
    } else {
        
    }
    println!("done: {}", 0);
    std::process::ExitCode::SUCCESS
}
