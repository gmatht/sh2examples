use std::cell::Cell;


fn __sh_split_words(s: &str) -> Vec<String> {
    s.split(|c: char| c == ' ' || c == '\t' || c == '\n').filter(|w| !w.is_empty()).map(str::to_string).collect()
}

fn main() -> std::process::ExitCode {
    let __SHV_i: Cell<i64> = Cell::new(0);
    let __SHV_j: Cell<i64> = Cell::new(0);
    for __sh_lv1 in [1, 2, 3, 4, 5] {
        __SHV_i.set(__sh_lv1);
        println!("Number: {}", __sh_lv1);
    }
    for __sh_w2 in [1, 2, 3] {
        __SHV_i.set(__sh_w2);
        __SHV_j.set(__SHV_j.get() + 1);
    }
    { let __sh_w = [__sh_split_words(&__SHV_j.get().to_string())].concat(); if !__sh_w.is_empty() { print!("{}", __sh_w.join(" ")); } println!(); }
    __SHV_i.set(0);
    let mut __sh_while_ran3 = false;
    let mut __sh_while_last4 = 0;
    while __SHV_i.get() < 10 {
        __sh_while_ran3 = true;
        println!("Counter: {}", __SHV_i.get());
        __SHV_i.set(__SHV_i.get() + 1);
        __sh_while_last4 = (0);
    }
    std::process::ExitCode::from((if !__sh_while_ran3 { (0) } else { (__sh_while_last4) }) as u8)
}
