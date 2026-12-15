fn main() -> std::process::ExitCode {
    let __sh_arg = |i: usize| std::env::args().nth(i + 1).unwrap_or_default();
    if (__sh_arg(0) == "-h") || (__sh_arg(0) == "--help") {
        let _ = {let mut c = std::process::Command::new((&["usage"])[0]);
        c.args(&(&["usage"])[1..]);
        let _ = std::io::Write::flush(&mut std::io::stdout());
        (c).spawn().map_or(1, |mut ch| ch.wait().map_or(1, |s| s.code().unwrap_or(1)))}; 
        {}
        std::process::exit(0);
    } else if __sh_arg(0) == "--version" {
        println!("{}", std::env::var("VERSION").unwrap_or_default());
        {}
        std::process::exit(0);
    } else {
        
    }
    std::process::ExitCode::from(0 as u8)
}
