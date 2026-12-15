

fn __sh_split_words(s: &str) -> Vec<String> {
    s.split(|c: char| c == ' ' || c == '\t' || c == '\n').filter(|w| !w.is_empty()).map(str::to_string).collect()
}

fn main() -> std::process::ExitCode {
    {}
    std::process::exit(((__sh_split_words(&0.to_string())).join(" ").trim().parse::<i64>().unwrap_or(0)) as i32);
}
