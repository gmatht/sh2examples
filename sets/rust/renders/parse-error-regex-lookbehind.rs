fn main() -> std::process::ExitCode {
    println!("{}", "hello".to_string().chars().map(|__sh_ch| match "h".chars().position(|__sh_from_ch| __sh_from_ch == __sh_ch) { Some(i) => "H".chars().nth(i.min(0)).unwrap_or(__sh_ch), None => __sh_ch }).collect::<String>());
    println!("exit: {}", ((0) as i32));
    std::process::ExitCode::SUCCESS
}
