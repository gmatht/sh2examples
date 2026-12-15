

fn main() -> std::process::ExitCode {
    f();
    println!("exit: {}", 0);
    std::process::ExitCode::SUCCESS
}

#[allow(dead_code)]
fn f() {
    print!("hello\n");
    
}
