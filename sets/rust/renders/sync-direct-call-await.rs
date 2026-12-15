

fn main() -> std::process::ExitCode {
    f();
    std::process::ExitCode::from(0 as u8)
}

#[allow(dead_code)]
fn g() {
    {
        println!("{}", "hi");
        
    }
}

#[allow(dead_code)]
fn f() {
    g();
}
