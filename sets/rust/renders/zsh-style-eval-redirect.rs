fn __sh_spawn(cmd: &str) -> i32 {
    let mut c = std::process::Command::new("bash");
    c.args(["-c", cmd]);
    let _ = std::io::Write::flush(&mut std::io::stdout()); (c).spawn().map_or(1, |mut ch| ch.wait().map_or(1, |s| s.code().unwrap_or(1)))
}

fn main() -> std::process::ExitCode {
    let _ = __sh_spawn(&format!("\n  proxy() {{\n    if [[ -n \"{}\" && -z \"{}\" ]]; then\n      SHELLPROXY_URL=\"{}\"\n    fi\n  }}\n", std::env::var("DEFAULT_PROXY").unwrap_or_default(), std::env::var("SHELLPROXY_URL").unwrap_or_default(), std::env::var("DEFAULT_PROXY").unwrap_or_default())); 
    print!("SHELLPROXY_URL=[{}]\n", std::env::var("SHELLPROXY_URL").unwrap_or_default());
    std::process::ExitCode::SUCCESS
}
