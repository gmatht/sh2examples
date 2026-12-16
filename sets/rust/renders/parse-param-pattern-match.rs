fn __sh_match_class_ch(pat: &str, t: &[char]) -> bool {
    let p: Vec<char> = pat.split('\0').next().unwrap_or(pat).chars().collect();
    fn one(p: &[char], pi: usize, c: char) -> Option<usize> {
        match *p.get(pi)? {
            '*' => None,
            '?' => Some(pi + 1),
            '[' => {
                let mut j = pi + 1;
                let neg = j < p.len() && (p[j] == '!' || p[j] == '^');
                j += neg as usize;
                let (mut hit, mut first) = (false, true);
                while j < p.len() && (p[j] != ']' || first) {
                    let step = if j + 2 < p.len() && p[j + 1] == '-' && p[j + 2] != ']' { 3 } else { 1 };
                    if p[j] <= c && c <= p[j + step - 1] { hit = true; }
                    first = false; j += step;
                }
                if hit != neg { Some(if j < p.len() { j + 1 } else { j }) } else { None }
            }
            ch => if ch == c { Some(pi + 1) } else { None },
        }
    }
    let (mut pi, mut ti, mut star, mut mark) = (0usize, 0usize, usize::MAX, 0usize);
    while ti < t.len() {
        if let Some(next) = one(&p, pi, t[ti]) { pi = next; ti += 1; }
        else if p.get(pi) == Some(&'*') { star = pi; mark = ti; pi += 1; }
        else if star != usize::MAX { pi = star + 1; mark += 1; ti = mark; }
        else { return false; }
    }
    while p.get(pi) == Some(&'*') { pi += 1; }
    pi == p.len()
}

fn __sh_strippre(s: &str, pat: &str, greedy: bool, m: fn(&str, &[char]) -> bool) -> String {
    let ch: Vec<char> = s.chars().collect();
    let n = ch.len();
    let hit = if greedy { (0..=n).rev().find(|&l| m(pat, &ch[..l])) } else { (0..=n).find(|&l| m(pat, &ch[..l])) };
    match hit { Some(l) => ch[l..].iter().collect(), None => s.to_string() }
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let p = "/opt/tool/git-tool";
    let basename = __sh_strippre(&p, "*[/\\\\]", true, __sh_match_class_ch);
    println!("{}", { let __sh_str: String = basename.clone().to_string(); if let Some(__sh_res) = __sh_str.strip_prefix("git-") { __sh_res.to_string() } else { __sh_str } });
    std::process::ExitCode::SUCCESS
}
