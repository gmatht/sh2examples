fn __sh_split_words(s: &str) -> Vec<String> {
    s.split(|c: char| c == ' ' || c == '\t' || c == '\n').filter(|w| !w.is_empty()).map(str::to_string).collect()
}

fn main() -> std::process::ExitCode {
    { let __sh_w = [__sh_split_words(&{ let __sh_value = std::env::var("MOUNTPOINT").unwrap_or_default(); if __sh_value.is_empty() { format!("{}", std::env::var("NAME").unwrap_or_default()) } else { __sh_value.to_string() } })].concat(); if !__sh_w.is_empty() { print!("{}", __sh_w.join(" ")); } println!(); }
    std::process::ExitCode::SUCCESS
}
