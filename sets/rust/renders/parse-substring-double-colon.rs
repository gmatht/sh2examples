fn __sh_substr(s: &str, off: i64, len: i64) -> String {
    let n = s.chars().count() as i64;
    let o = (if off < 0 { n + off } else { off }).clamp(0, n);
    let l = if len < 0 { (n + len).saturating_sub(o) } else { len };
    s.chars().skip(o as usize).take(l.clamp(0, n - o) as usize).collect()
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let x = "hello world";
    println!("{}", __sh_substr(&(x), 0, -2));
    println!("{}", { let __sh_rev: Vec<char> = x.chars().collect(); __sh_rev.iter().rev().take(3).rev().collect::<String>() });
    std::process::ExitCode::SUCCESS
}
