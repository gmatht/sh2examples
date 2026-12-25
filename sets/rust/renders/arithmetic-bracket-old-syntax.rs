use std::cell::Cell;


fn __sh_split_words(s: &str) -> Vec<String> {
    s.split(|c: char| c == ' ' || c == '\t' || c == '\n').filter(|w| !w.is_empty()).map(str::to_string).collect()
}

fn main() -> std::process::ExitCode {
    let __SHV_i: Cell<i64> = Cell::new(0);
    let __SHV_j: Cell<i64> = Cell::new(0);
    __SHV_i.set(0);
    __SHV_i.set(__SHV_i.get() + 1);
    __SHV_j.set(__SHV_j.get() + 1);
    { let __sh_w = [__sh_split_words(&__SHV_i.get().to_string()), __sh_split_words(&__SHV_j.get().to_string())].concat(); if !__sh_w.is_empty() { print!("{}", __sh_w.join(" ")); } println!(); }
    std::process::ExitCode::SUCCESS
}
