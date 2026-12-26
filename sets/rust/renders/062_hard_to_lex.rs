use std::sync::atomic::Ordering;

static __SH_RC: std::sync::atomic::AtomicI32 = std::sync::atomic::AtomicI32::new(0);
static __SH_ARGV: std::sync::Mutex<Vec<String>> = std::sync::Mutex::new(Vec::new());
static __SH_OUT: std::sync::Mutex<Option<Vec<u8>>> = std::sync::Mutex::new(None);
thread_local! { static __SH_OUTFILE_TL: std::cell::RefCell<Option<std::fs::File>> = const { std::cell::RefCell::new(None) }; }
static __SH_STDIN: std::sync::Mutex<Option<Box<dyn std::io::Read + Send>>> = std::sync::Mutex::new(None);
static __SH_STDIN_PATH: std::sync::Mutex<Option<std::path::PathBuf>> = std::sync::Mutex::new(None);

static __SH_PIPESTATUS: std::sync::Mutex<Vec<i32>> = std::sync::Mutex::new(Vec::new());

static __SH_ARITH_ERR: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);
static __SH_ARITH_WORD_FAIL: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);
static __SH_RET: std::sync::Mutex<String> = std::sync::Mutex::new(String::new());

thread_local! { #[allow(non_upper_case_globals)] static __SHV_array: std::cell::RefCell<Vec<String>> = const { std::cell::RefCell::new(Vec::new()) }; }

thread_local! { #[allow(non_upper_case_globals)] static __SHV_param1: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }

thread_local! { #[allow(non_upper_case_globals)] static __SHV_result: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }
thread_local! { #[allow(non_upper_case_globals)] static __SHV_var1: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }

fn __sh_print_words(ws: &[Vec<String>], nl: bool, esc: bool) {
    // no echo in this program used -e, so `esc` is always false — the
    // unescape arm (and its __sh_echo_esc dependency) is compiled out.
    let _ = esc;
    // a word's `$((…))` arith expansion FAILED (an empty positional
    // makes the expanded text a syntax error) — bash suppresses the
    // WHOLE simple command, not just the word
    if __SH_ARITH_WORD_FAIL.swap(false, Ordering::SeqCst) { return; }
    let mut s = String::new();
    let mut first = true;
    for w in ws {
        for x in w {
            if !first { s.push(' '); }
            first = false;
            s.push_str(x);
        }
    }
    if nl { s.push('\n'); }
    let mut used = false;
    __SH_OUTFILE_TL.with(|v| { if let Some(f) = v.borrow_mut().as_mut() { let _ = std::io::Write::write_all(f, s.as_bytes()); used = true; } });
    if used { return; }
    if let Some(b) = __SH_OUT.lock().unwrap().as_mut() {
        b.extend_from_slice(s.as_bytes());
        return;
    }
    print!("{}", s);
}

fn __sh_capture_rc(cmd: &str) -> (String, i32) {
    let mut c = std::process::Command::new("bash");
    c.arg("-c").arg(cmd);
    c.stdout(std::process::Stdio::piped());
    c.stdin(std::process::Stdio::inherit());
    let mut ch = match c.spawn() { Ok(x) => x, Err(_) => return (String::new(), 1) };
    let mut out = Vec::new();
    if let Some(mut so) = ch.stdout.take() {
        let _ = std::io::Read::read_to_end(&mut so, &mut out);
    }
    let rc = ch.wait().map(|s| s.code().unwrap_or(1)).unwrap_or(1);
    let mut s = String::from_utf8_lossy(&out).to_string();
    while s.ends_with('\n') { s.pop(); }
    (s, rc)
}

fn __sh_spawn(cmd: &str, input: Option<&[u8]>) -> i32 {
    // a shell-out inside a native stage inherits the stage's stdin
    // (`echo x | grep -f <(…)` — the grep reads the echo's buffer)
    let mut input = input.map(|d| d.to_vec());
    let stdin_path = __SH_STDIN_PATH.lock().unwrap().clone();
    if input.is_none() && stdin_path.is_none() {
        if let Some(mut r) = __SH_STDIN.lock().unwrap().take() {
            let mut d = Vec::new();
            let _ = std::io::Read::read_to_end(&mut r, &mut d);
            input = Some(d);
        }
    }
    let want_out = __SH_OUT.lock().unwrap().is_some() || __SH_OUTFILE_TL.with(|v| v.borrow().is_some());
    let mut c = std::process::Command::new("bash");
    c.arg("-c").arg(cmd);
    if !want_out {
        // the child inherits fd 1 raw — flush Rust's buffered stdout
        // first so prints BEFORE the child hit the pipe first
        let _ = std::io::Write::flush(&mut std::io::stdout());
    }
    if want_out { c.stdout(std::process::Stdio::piped()); }
    if input.is_none() {
        if let Some(p) = &stdin_path {
            // the child must see the REAL device fd (`tty < /dev/pts/5`
            // needs isatty, which a byte pipe lacks)
            if let Ok(f) = std::fs::File::open(p) {
                c.stdin(std::process::Stdio::from(f));
            }
        }
    }
    if input.is_some() { c.stdin(std::process::Stdio::piped()); }
    let mut ch = match c.spawn() { Ok(x) => x, Err(_) => return 1 };
    if let Some(data) = input {
        if let Some(mut si) = ch.stdin.take() { let _ = std::io::Write::write_all(&mut si, &data); }
    }
    let mut out = Vec::new();
    if let Some(mut so) = ch.stdout.take() {
        let _ = std::io::Read::read_to_end(&mut so, &mut out);
    }
    let rc = ch.wait().map(|s| s.code().unwrap_or(1)).unwrap_or(1);
    if !out.is_empty() {
        let mut used = false;
        __SH_OUTFILE_TL.with(|v| { if let Some(f) = v.borrow_mut().as_mut() { let _ = std::io::Write::write_all(f, &out); used = true; } });
        if !used {
            if let Some(b) = __SH_OUT.lock().unwrap().as_mut() {
                b.extend_from_slice(&out);
            } else {
                let _ = std::io::Write::write_all(&mut std::io::stdout(), &out);
            }
        }
    }
    rc
}

fn __sh_fnmatch(pat: &str, s: &str) -> bool {
    // bash's pattern matcher treats the pattern as a C string — a NUL
    // truncates it (so `*$'\x00'*` is effectively just `*` and always
    // matches)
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
            '[' => {
                if t.is_empty() { return false; }
                let mut j = 1;
                let neg = j < p.len() && (p[j] == '!' || p[j] == '^');
                if neg { j += 1; }
                let mut matched = false;
                let mut first = true;
                while j < p.len() && (p[j] != ']' || first) {
                    first = false;
                    if j + 2 < p.len() && p[j + 1] == '-' && p[j + 2] != ']' {
                        if t[0] >= p[j] && t[0] <= p[j + 2] { matched = true; }
                        j += 3;
                    } else {
                        if t[0] == p[j] { matched = true; }
                        j += 1;
                    }
                }
                if j < p.len() && p[j] == ']' { j += 1; }
                if matched != neg { m(&p[j..], &t[1..]) } else { false }
            }
            '\\' => p.len() > 1 && !t.is_empty() && t[0] == p[1] && m(&p[2..], &t[1..]),
            c if (c == '@' || c == '?' || c == '*' || c == '+' || c == '!')
                && p.len() > 1 && p[1] == '(' => {
                // extglob: parse the group's alternatives
                let mut depth = 1;
                let mut j = 2;
                let mut alts: Vec<Vec<char>> = Vec::new();
                let mut cur: Vec<char> = Vec::new();
                while j < p.len() && depth > 0 {
                    match p[j] {
                        '(' => { depth += 1; cur.push(p[j]); }
                        ')' => {
                            depth -= 1;
                            if depth == 0 {
                                alts.push(cur.clone());
                            } else { cur.push(p[j]); }
                        }
                        '|' if depth == 1 => { alts.push(std::mem::take(&mut cur)); }
                        ch => cur.push(ch),
                    }
                    j += 1;
                }
                if depth != 0 { return false; }
                let rest = &p[j..];
                match c {
                    '@' => {
                        for a in &alts {
                            let mut joined = a.clone();
                            joined.extend_from_slice(rest);
                            if m(&joined, t) { return true; }
                        }
                        false
                    }
                    '?' => {
                        if m(rest, t) { return true; }
                        for a in &alts {
                            let mut joined = a.clone();
                            joined.extend_from_slice(rest);
                            if m(&joined, t) { return true; }
                        }
                        false
                    }
                    '*' => {
                        // *(alts)rest  =  rest  |  a ++ *(alts)rest  (some alt a)
                        if m(rest, t) { return true; }
                        for a in &alts {
                            for i in 1..=t.len() {
                                if m(a, &t[..i]) && m(p, &t[i..]) { return true; }
                            }
                        }
                        false
                    }
                    '+' => {
                        // +(alts)rest  =  a ++ *(alts)rest  (at least one alt a)
                        for a in &alts {
                            for i in 1..=t.len() {
                                if m(a, &t[..i]) && m(p, &t[i..]) { return true; }
                            }
                        }
                        false
                    }
                    _ => {
                        // !(alts)rest: t = t1 ++ t2 with t2 matching rest
                        // and t1 matching NO alternative
                        for i in 0..=t.len() {
                            if m(rest, &t[i..]) {
                                let mut ok = true;
                                for a in &alts {
                                    if m(a, &t[..i]) { ok = false; break; }
                                }
                                if ok { return true; }
                            }
                        }
                        false
                    }
                }
            }
            c => !t.is_empty() && t[0] == c && m(&p[1..], &t[1..]),
        }
    }
    m(&p, &t)
}

fn __sh_strippre(s: &str, pat: &str, greedy: bool) -> String {
    let ch: Vec<char> = s.chars().collect();
    if greedy {
        let mut l = ch.len();
        loop {
            let pre: String = ch[..l].iter().collect();
            if __sh_fnmatch(pat, &pre) { return ch[l..].iter().collect(); }
            if l == 0 { break; }
            l -= 1;
        }
    } else {
        let mut l = 0;
        while l <= ch.len() {
            let pre: String = ch[..l].iter().collect();
            if __sh_fnmatch(pat, &pre) { return ch[l..].iter().collect(); }
            l += 1;
        }
    }
    s.to_string()
}

fn __sh_stripsuf(s: &str, pat: &str, greedy: bool) -> String {
    let ch: Vec<char> = s.chars().collect();
    if greedy {
        // longest suffix = smallest prefix index
        let mut l = 0;
        while l <= ch.len() {
            let suf: String = ch[l..].iter().collect();
            if __sh_fnmatch(pat, &suf) { return ch[..l].iter().collect(); }
            l += 1;
        }
    } else {
        let mut l = ch.len();
        loop {
            let suf: String = ch[l..].iter().collect();
            if __sh_fnmatch(pat, &suf) { return ch[..l].iter().collect(); }
            if l == 0 { break; }
            l -= 1;
        }
    }
    s.to_string()
}

fn __sh_arg(i: usize) -> String {
    __SH_ARGV.lock().unwrap().get(i).cloned().unwrap_or_default()
}

type __ShCapState = (Option<Vec<u8>>, Option<Box<dyn std::io::Read + Send>>, Option<std::fs::File>);
fn __sh_cap_begin() -> __ShCapState {
    let oldout = __SH_OUTFILE_TL.with(|v| v.borrow_mut().take());
    let old = __SH_OUT.lock().unwrap().take();
    *__SH_OUT.lock().unwrap() = Some(Vec::new());
    let oldin = __SH_STDIN.lock().unwrap().take();
    (old, oldin, oldout)
}

fn __sh_cap_end(st: __ShCapState, via_ret: bool) -> String {
    let (old, oldin, oldout) = st;
    *__SH_STDIN.lock().unwrap() = oldin;
    let cap_out = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = old;
    __SH_OUTFILE_TL.with(|v| *v.borrow_mut() = oldout);
    let mut s = if !via_ret { String::from_utf8_lossy(&cap_out).to_string() } else {
        let cap_ret = __SH_RET.lock().unwrap().clone();
        *__SH_RET.lock().unwrap() = String::new();
        if cap_out.is_empty() { cap_ret } else { String::from_utf8_lossy(&cap_out).to_string() }
    };
    // `$(...)` strips the trailing newlines
    while s.ends_with('\n') { s.pop(); }
    s
}

#[allow(non_upper_case_globals)]
fn main() {
    println!("{}", "Testing ambiguous operators...".to_string());
    __SHV_result.with(|v| *v.borrow_mut() = { let __v = (512).to_string(); let __e = __SH_ARITH_ERR.swap(false, Ordering::SeqCst); __SH_RC.store(if __e { 1 } else { 0 }, Ordering::SeqCst); if __e { String::new() } else { __v } });
    __SH_RC.store(0, Ordering::SeqCst);
    println!("{}", format!("2**3**2 = {}", __SHV_result.with(|v| v.borrow().clone())));
    println!("{}", "Testing complex parameter expansions...".to_string());
    let complex_var = "hello world".to_string();
    println!("{}", __sh_strippre(&complex_var.clone(), "*o", false));
    println!("{}", __sh_strippre(&complex_var.clone(), "*o", true));
    println!("{}", __sh_stripsuf(&complex_var.clone(), "o*", false));
    println!("{}", __sh_stripsuf(&complex_var.clone(), "o*", true));
    println!("{}", "Testing complex here-documents...".to_string());
    print!("{}", "This is a test line\nThis is not a test line\nThis is another test line\n".to_string());
    println!("{}", "Testing nested arithmetic...".to_string());
    __SHV_result.with(|v| *v.borrow_mut() = { let __v = (40).to_string(); let __e = __SH_ARITH_ERR.swap(false, Ordering::SeqCst); __SH_RC.store(if __e { 1 } else { 0 }, Ordering::SeqCst); if __e { String::new() } else { __v } });
    __SH_RC.store(0, Ordering::SeqCst);
    println!("{}", format!("Complex arithmetic: {}", __SHV_result.with(|v| v.borrow().clone())));
    println!("{}", "Testing nested command substitution...".to_string());
    println!("{}", format!("Current dir: {}", { let __v = std::env::var("PWD").unwrap_or_default(); if __v.is_empty() { format!("{}", __sh_capture_rc(&"pwd").0) } else { __v.to_string() } }));
    println!("{}", format!("User: {}", { let __v = std::env::var("USER").unwrap_or_default(); if __v.is_empty() { format!("{}", __sh_capture_rc(&"whoami").0) } else { __v.to_string() } }));
    println!("{}", "Testing process substitution...".to_string());
    println!("{}", "Testing complex brace expansion...".to_string());
    println!("{}", "a1x a1y a1z a2x a2y a2z a3x a3y a3z b1x b1y b1z b2x b2y b2z b3x b3y b3z c1x c1y c1z c2x c2y c2z c3x c3y c3z".to_string());
    println!("{}", "Testing simple case patterns...".to_string());
    let __sh_case4 = __sh_arg(0);
    if (__sh_case4 == "test") {
        print!("{}", "Matched test\n");
    } else if true {
        print!("{}", "Default case\n");
    } else {
        __SH_RC.store(0, Ordering::SeqCst);
    }
    println!("{}", "Testing simple pipeline...".to_string());
    let mut __sh_pbuf5: Vec<u8> = Vec::new();
    __SH_PIPESTATUS.lock().unwrap().clear();
    __SH_RC.store(__sh_spawn(&format!("{} | {}", format!("{} | {}", "'ls' '-l' '-a'".to_string(), "'grep' '^d'".to_string()), "'head' '-5'".to_string()), Some(&__sh_pbuf5)), Ordering::SeqCst);
    __SH_PIPESTATUS.lock().unwrap().push(__SH_RC.load(Ordering::SeqCst));
    println!("{}", "Testing mixed arithmetic...".to_string());
    __SHV_result.with(|v| *v.borrow_mut() = { let __v = (776).to_string(); let __e = __SH_ARITH_ERR.swap(false, Ordering::SeqCst); __SH_RC.store(if __e { 1 } else { 0 }, Ordering::SeqCst); if __e { String::new() } else { __v } });
    __SH_RC.store(0, Ordering::SeqCst);
    println!("{}", format!("Mixed base result: {}", __SHV_result.with(|v| v.borrow().clone())));
    println!("{}", "Testing complex string interpolation...".to_string());
    let message = format!("Hello, {}! Your home is {}", { let __v = std::env::var("USER").unwrap_or_default(); if __v.is_empty() { format!("{}", __sh_capture_rc(&"whoami").0) } else { __v.to_string() } }, { let __v = std::env::var("HOME").unwrap_or_default(); if __v.is_empty() { format!("{}", ("~".to_string(), 0).0) } else { __v.to_string() } });
    println!("{}", message.clone());
    println!("{}", "Testing simple test expressions...".to_string());
    if std::path::Path::new("file.txt").is_file() {
        println!("{}", "File exists".to_string());
    } else {
        println!("{}", "File does not exist".to_string());
    }
    println!("{}", "Testing complex array operations...".to_string());
    __SHV_array.with(|v| *v.borrow_mut() = vec!["item1".to_string(), "item2".to_string(), "item3".to_string()]);
    __SHV_array.with(|v| { let mut b = v.borrow_mut(); for __w in vec!["item4".to_string()] { b.push(__w); } });
    __SH_RC.store(0, Ordering::SeqCst);
    println!("{}", format!("Array: {}", __SHV_array.with(|v| v.borrow().clone()).join(" ")));
    println!("{}", format!("Length: {}", __SHV_array.with(|v| v.borrow().len() as i64).to_string()));
    println!("{}", format!("First item: {}", { let __k: i64 = 0; let __n = __SHV_array.with(|v| v.borrow().len()) as i64; let __idx = if __k < 0 { __n + __k } else { __k }; __SHV_array.with(|v| v.borrow().get(__idx as usize).cloned().unwrap_or_default()) }));
    complex_function("test\"quote".to_string().to_string(), "second_param".to_string().to_string(), "third\"param".to_string().to_string());
    test_locals("hello".to_string().to_string(), "world".to_string().to_string());
    std::process::exit(__SH_RC.load(Ordering::SeqCst));
}

fn complex_function(p0: String, p1: String, p2: String) {
    __SHV_param1.with(|v| *v.borrow_mut() = p0.clone());
    __SH_RC.store(0, Ordering::SeqCst);
    let param2 = { let __v = p1.clone(); if __v.is_empty() { "default".to_string() } else { __v.to_string() } };
    let param3 = p2.clone().replace("\\\"", "\\\\\\\"");
    __SH_RC.store(0, Ordering::SeqCst);
    __sh_print_words(&[vec![format!("Param1: {}", __SHV_param1.with(|v| v.borrow().clone()))]], true, false);
    __SH_RC.store(0, Ordering::SeqCst);
    __sh_print_words(&[vec![format!("Param2: {}", param2.clone())]], true, false);
    __SH_RC.store(0, Ordering::SeqCst);
    __sh_print_words(&[vec![format!("Param3: {}", param3.clone())]], true, false);
    __SH_RC.store(0, Ordering::SeqCst);
    __SHV_result.with(|v| *v.borrow_mut() = [{ let __si = {
    let __cap_state = __sh_cap_begin();
    let mut __sh_pbuf6: Vec<u8> = Vec::new();
    __SH_PIPESTATUS.lock().unwrap().clear();
    {
    let __sh_oldout7 = __SH_OUTFILE_TL.with(|v| v.borrow_mut().take());
    let __old = __SH_OUT.lock().unwrap().take();
    *__SH_OUT.lock().unwrap() = Some(Vec::new());
    __sh_print_words(&[vec![__SHV_param1.with(|v| v.borrow().clone())]], true, false);
    __SH_RC.store(0, Ordering::SeqCst);
    __sh_pbuf6 = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = __old;
    __SH_OUTFILE_TL.with(|v| *v.borrow_mut() = __sh_oldout7);
    __SH_PIPESTATUS.lock().unwrap().push(__SH_RC.load(Ordering::SeqCst));
}
    __SH_RC.store(__sh_spawn("'sed' 's/old/new/g'", Some(&__sh_pbuf6)), Ordering::SeqCst);
    __SH_PIPESTATUS.lock().unwrap().push(__SH_RC.load(Ordering::SeqCst));
    let __s = __sh_cap_end(__cap_state, false);
    __s
}; let __st = __si.strip_suffix('\n').unwrap_or(&__si); if __st.len() >= 6 && (__st.starts_with("list#") || __st.starts_with("obj#")) && __st[5..].parse::<usize>().is_ok() { vec![__si.to_string()] } else { __si.split(|c| c == ' ' || c == '\t' || c == '\n') .filter(|x| !x.is_empty()).map(|x| x.to_string()).collect::<Vec<String>>() } }].concat().join(" "));
    __SH_RC.store(0, Ordering::SeqCst);
    __sh_print_words(&[vec![format!("Result: {}", __SHV_result.with(|v| v.borrow().clone()))]], true, false);
    __SH_RC.store(0, Ordering::SeqCst);
}

fn test_locals(p0: String, p1: String) {
    __SHV_var1.with(|v| *v.borrow_mut() = p0.clone());
    __SH_RC.store(0, Ordering::SeqCst);
    let var2 = { let __v = p1.clone(); if __v.is_empty() { "default_value".to_string() } else { __v.to_string() } };
    __SH_RC.store(0, Ordering::SeqCst);
    let var3 = {
    let __cap_state = __sh_cap_begin();
    let mut __sh_pbuf8: Vec<u8> = Vec::new();
    __SH_PIPESTATUS.lock().unwrap().clear();
    {
    let __sh_oldout9 = __SH_OUTFILE_TL.with(|v| v.borrow_mut().take());
    let __old = __SH_OUT.lock().unwrap().take();
    *__SH_OUT.lock().unwrap() = Some(Vec::new());
    __sh_print_words(&[vec![__SHV_var1.with(|v| v.borrow().clone())]], true, false);
    __SH_RC.store(0, Ordering::SeqCst);
    __sh_pbuf8 = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = __old;
    __SH_OUTFILE_TL.with(|v| *v.borrow_mut() = __sh_oldout9);
    __SH_PIPESTATUS.lock().unwrap().push(__SH_RC.load(Ordering::SeqCst));
}
    __SH_RC.store(__sh_spawn("'tr' '[:lower:]' '[:upper:]'", Some(&__sh_pbuf8)), Ordering::SeqCst);
    __SH_PIPESTATUS.lock().unwrap().push(__SH_RC.load(Ordering::SeqCst));
    let __s = __sh_cap_end(__cap_state, false);
    __s
};
    __SH_RC.store(0, Ordering::SeqCst);
    __sh_print_words(&[vec![format!("Var1: {}", __SHV_var1.with(|v| v.borrow().clone()))]], true, false);
    __SH_RC.store(0, Ordering::SeqCst);
    __sh_print_words(&[vec![format!("Var2: {}", var2.clone())]], true, false);
    __SH_RC.store(0, Ordering::SeqCst);
    __sh_print_words(&[vec![format!("Var3: {}", var3.clone())]], true, false);
    __SH_RC.store(0, Ordering::SeqCst);
}