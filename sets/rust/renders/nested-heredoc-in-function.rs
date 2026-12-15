use std::sync::Mutex;


fn main() -> std::process::ExitCode {
    show_help();
    println!("exit: {}", 0);
    std::process::ExitCode::SUCCESS
}

#[allow(dead_code)]
fn show_help() {
    { let __sh_c = "Usage: script [options]\n".to_string(); let _ = std::io::Write::write_all(&mut std::io::stdout(), __sh_c.as_bytes()); }
}
