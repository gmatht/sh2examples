fn __sh_fnmatch(pat: &str, s: &str) -> bool {
    let pat = pat.split('\0').next().unwrap_or(pat);
    let p: Vec<char> = pat.chars().collect();
    let t: Vec<char> = s.chars().collect();
    fn m(p: &[char], t: &[char]) -> bool {
        if p.is_empty() { return t.is_empty(); }
        match p[0] {
            '*' => {
                for i in 0..=t.len() { if m(&p[1..], &t[i..]) { return true; } }
                false
            }
            '?' => !t.is_empty() && m(&p[1..], &t[1..]),
            '\\' => p.len() > 1 && !t.is_empty() && t[0] == p[1] && m(&p[2..], &t[1..]),
            c => !t.is_empty() && t[0] == c && m(&p[1..], &t[1..]),
        }
    }
    m(&p, &t)
}

fn main() -> std::process::ExitCode {
    let __sh_case0 = std::env::var("i").unwrap_or_default();
    if __sh_fnmatch("*'\n'*", &__sh_case0) || __sh_fnmatch("*'&'*", &__sh_case0) || __sh_fnmatch("*'\\'*", &__sh_case0) || __sh_fnmatch("*'|'*", &__sh_case0) {
        print!("match\n");
    } else {
    }
    std::process::ExitCode::SUCCESS
}
