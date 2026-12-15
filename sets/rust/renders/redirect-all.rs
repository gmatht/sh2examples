

fn main() -> std::process::ExitCode {
    if !{
let __sh_v0 = {let mut c = std::process::Command::new("bash");
c.args(["-c", &format!("{} > {}", "'command' '-v' 'nonexistent'", (format!("'{}'", ("/dev/null").replace('\'', "'\\''"))))]);
let _ = std::io::Write::flush(&mut std::io::stdout());
(c).spawn().map_or(1, |mut ch| ch.wait().map_or(1, |s| s.code().unwrap_or(1)))};
(__sh_v0) == 0
} {
        print!("not found\n");
    } else {
        
    }
    println!("exit: {}", 0);
    std::process::ExitCode::SUCCESS
}
