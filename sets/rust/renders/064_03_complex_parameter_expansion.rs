fn __sh_substr(s: &str, off: i64, len: i64) -> String {
    let ch: Vec<char> = s.chars().collect();
    let n = ch.len() as i64;
    let mut o = if off < 0 { n + off } else { off };
    if o < 0 { o = 0; }
    if o > n { return String::new(); }
    let mut l = if len == i64::MIN { n - o } else if len < 0 { n + len - o } else { len };
    if l < 0 { l = 0; }
    if o + l > n { l = n - o; }
    ch[o as usize..(o + l) as usize].iter().collect()
}

fn main() {
    let name = "John Doe";
    println!("{}", format!("Hello {}", "John_Doe".to_string()));
    println!("{}", format!("Length: {}", "8".to_string()));
    println!("{}", format!("First: {}", "John".to_string()));
    println!("{}", format!("Last: {}", __sh_substr(&name, -3, i64::MIN)));
}