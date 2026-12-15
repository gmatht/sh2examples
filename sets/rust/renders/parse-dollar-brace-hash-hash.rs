fn main() -> std::process::ExitCode {
    let p = "/usr/local/bin/example";
    if p.rsplit_once("/").map_or(p, |x| x.1) == "example" {
        print!("it is example\n");
    } else {
    }
    std::process::ExitCode::SUCCESS
}
