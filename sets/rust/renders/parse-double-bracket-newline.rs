fn main() -> std::process::ExitCode {
    let other = String::new();
    let var = String::new();
    if (var.clone() != "") && (other.clone() == "") {
        print!("test\n");
    } else {
    }
    std::process::ExitCode::SUCCESS
}
