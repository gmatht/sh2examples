use std::sync::atomic::Ordering;

static __SH_RC: std::sync::atomic::AtomicI32 = std::sync::atomic::AtomicI32::new(0);

static __SH_OUT: std::sync::Mutex<Option<Vec<u8>>> = std::sync::Mutex::new(None);
thread_local! { static __SH_OUTFILE_TL: std::cell::RefCell<Option<std::fs::File>> = const { std::cell::RefCell::new(None) }; }
static __SH_STDIN: std::sync::Mutex<Option<Box<dyn std::io::Read + Send>>> = std::sync::Mutex::new(None);
static __SH_STDIN_PATH: std::sync::Mutex<Option<std::path::PathBuf>> = std::sync::Mutex::new(None);

static __SH_PIPESTATUS: std::sync::Mutex<Vec<i32>> = std::sync::Mutex::new(Vec::new());

static __SH_ARITH_WORD_FAIL: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);

thread_local! { #[allow(non_upper_case_globals)] static __SHV_ecol: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }
thread_local! { #[allow(non_upper_case_globals)] static __SHV_emp: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }
thread_local! { #[allow(non_upper_case_globals)] static __SHV_s: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }
thread_local! { #[allow(non_upper_case_globals)] static __SHV_ueq: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }
thread_local! { #[allow(non_upper_case_globals)] static __SHV_un: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }
thread_local! { #[allow(non_upper_case_globals)] static __SHV_x: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }

fn __sh_q_printf(s: &str) -> String {
    if s.is_empty() { return "''".to_string(); }
    let mut ansi = false;
    for c in s.chars() {
        if matches!(c, '\0'..='\x1f' | '\x7f') { ansi = true; }
    }
    if ansi {
        let mut body = String::new();
        for c in s.chars() {
            match c {
                '\n' => body.push_str("\\n"),
                '\t' => body.push_str("\\t"),
                '\r' => body.push_str("\\r"),
                '\'' => body.push_str("\\'"),
                '\\' => body.push_str("\\\\"),
                c if matches!(c, '\0'..='\x1f' | '\x7f') => body.push_str(&format!("\\x{:02x}", u32::from(c))),
                _ => body.push(c),
            }
        }
        return format!("$'{}'", body);
    }
    let mut o = String::new();
    for c in s.chars() {
        match c {
            ' ' | '\'' | '\\' | '"' | '$' | '`' => { o.push('\\'); o.push(c); }
            _ => o.push(c),
        }
    }
    o
}

fn __sh_echo_esc(s: &str) -> (String, bool) {
    let mut o = String::new();
    let ch: Vec<char> = s.chars().collect();
    let mut i = 0;
    while i < ch.len() {
        if ch[i] == '\\' && i + 1 < ch.len() {
            i += 1;
            match ch[i] {
                'n' => o.push('\n'), 't' => o.push('\t'), 'r' => o.push('\r'),
                'a' => o.push('\x07'), 'b' => o.push('\x08'), 'f' => o.push('\x0c'),
                'v' => o.push('\x0b'), 'e' => o.push('\x1b'), '\\' => o.push('\\'),
                'c' => return (o, true),
                '0'..='7' => {
                    let mut n = 0; let mut k = 0;
                    while k < 3 && i + k < ch.len() && ch[i + k].is_ascii_digit() && ch[i + k] <= '7' {
                        n = n * 8 + ch[i + k].to_digit(8).unwrap(); k += 1;
                    }
                    o.push(char::from_u32(n & 0xff).unwrap_or('\0'));
                    i += k - 1;
                }
                'x' => {
                    let mut n = 0; let mut k = 0;
                    while k < 2 && i + 1 + k < ch.len() && ch[i + 1 + k].is_ascii_hexdigit() {
                        n = n * 16 + ch[i + 1 + k].to_digit(16).unwrap(); k += 1;
                    }
                    if k > 0 { o.push(char::from_u32(n).unwrap_or('\0')); i += k; }
                    else { o.push('x'); }
                }
                c => { o.push('\\'); o.push(c); }
            }
            i += 1;
        } else { o.push(ch[i]); i += 1; }
    }
    (o, false)
}

fn __sh_atoi(s: &str) -> i64 {
    let t = s.trim();
    if let Some(h) = t.strip_prefix("0x").or_else(|| t.strip_prefix("0X")) {
        return i64::from_str_radix(h, 16).unwrap_or(0);
    }
    t.parse::<i64>().unwrap_or(0)
}

fn __sh_atou(s: &str) -> u64 {
    let t = s.trim();
    if let Some(h) = t.strip_prefix("0x").or_else(|| t.strip_prefix("0X")) {
        return u64::from_str_radix(h, 16).unwrap_or(0);
    }
    t.parse::<u64>().unwrap_or(0)
}

fn __sh_atof(s: &str) -> f64 {
    s.trim().parse().unwrap_or(0.0)
}

fn __sh_print_words(ws: &[Vec<String>], nl: bool, _esc: bool) {
    if __SH_ARITH_WORD_FAIL.swap(false, Ordering::Relaxed) { return; }
    let mut s = ws.iter().flatten().map(String::as_str).collect::<Vec<_>>().join(" ");
    if nl { s.push('\n'); }
    __sh_sink(s.as_bytes());
}

fn __sh_printf(fmt: &str, args: &[String]) -> String {
    let mut out = String::new();
    let mut ai = 0usize;
    loop {
        let start_ai = ai;
        let ch: Vec<char> = fmt.chars().collect();
        let mut i = 0;
        while i < ch.len() {
            let c = ch[i];
            if c == '\\' && i + 1 < ch.len() {
                i += 1;
                match ch[i] {
                    'n' => out.push('\n'), 't' => out.push('\t'), 'r' => out.push('\r'),
                    'a' => out.push('\x07'), 'b' => out.push('\x08'), 'f' => out.push('\x0c'),
                    'v' => out.push('\x0b'), 'e' => out.push('\x1b'), '\\' => out.push('\\'),
                    'c' => return out,
                    '0'..='7' => {
                        let mut n = 0; let mut k = 0;
                        while k < 3 && i + k < ch.len() && ch[i + k].is_ascii_digit() && ch[i + k] <= '7' {
                            n = n * 8 + ch[i + k].to_digit(8).unwrap(); k += 1;
                        }
                        out.push(char::from_u32(n & 0xff).unwrap_or('\0'));
                        i += k - 1;
                    }
                    'x' => {
                        let mut n = 0; let mut k = 0;
                        while k < 2 && i + 1 + k < ch.len() && ch[i + 1 + k].is_ascii_hexdigit() {
                            n = n * 16 + ch[i + 1 + k].to_digit(16).unwrap(); k += 1;
                        }
                        if k > 0 { out.push(char::from_u32(n).unwrap_or('\0')); i += k; }
                        else { out.push('x'); }
                    }
                    _ => { out.push('\\'); out.push(ch[i]); }
                }
                i += 1;
                continue;
            }
            if c == '%' && i + 1 < ch.len() {
                let mut j = i + 1;
                let mut flags = String::new();
                while j < ch.len() && "-+ 0#".contains(ch[j]) { flags.push(ch[j]); j += 1; }
                let mut width = String::new();
                while j < ch.len() && ch[j].is_ascii_digit() { width.push(ch[j]); j += 1; }
                let mut prec: Option<String> = None;
                if j < ch.len() && ch[j] == '.' {
                    j += 1;
                    let mut p = String::new();
                    while j < ch.len() && ch[j].is_ascii_digit() { p.push(ch[j]); j += 1; }
                    prec = Some(p);
                }
                while j < ch.len() && "lhLzjt".contains(ch[j]) { j += 1; }
                if j >= ch.len() { out.push('%'); break; }
                let conv = ch[j];
                i = j + 1;
                if conv == '%' { out.push('%'); continue; }
                let arg = args.get(ai).cloned().unwrap_or_default();
                ai += 1;
                let w: usize = width.parse().unwrap_or(0);
                let left = flags.contains('-');
                let zero = flags.contains('0');
                let p = prec.as_ref().map(|s| s.parse().unwrap_or(0)).unwrap_or(-1);
                let mut piece = match conv {
                    's' => {
                        let t = arg.clone();
                        if p >= 0 { t.chars().take(p as usize).collect() } else { t }
                    }
                    'b' => {
                        let (t, _) = __sh_echo_esc(&arg);
                        if p >= 0 { t.chars().take(p as usize).collect() } else { t }
                    }
                    'q' => __sh_q_printf(&arg),
                    'c' => arg.chars().next().map(|c| c.to_string()).unwrap_or_default(),
                    'd' | 'i' => format!("{}", __sh_atoi(&arg)),
                    'u' => format!("{}", __sh_atou(&arg)),
                    'o' => format!("{:o}", __sh_atou(&arg)),
                    'x' => format!("{:x}", __sh_atou(&arg)),
                    'X' => format!("{:X}", __sh_atou(&arg)),
                    'f' | 'F' => {
                        let fv = __sh_atof(&arg);
                        let p2 = if p < 0 { 6 } else { p as usize };
                        format!("{:.*}", p2, fv)
                    }
                    'e' | 'E' => {
                        let fv = __sh_atof(&arg);
                        let p2 = if p < 0 { 6 } else { p as usize };
                        let s = format!("{:.*e}", p2, fv);
                        if conv == 'E' { s.to_uppercase() } else { s }
                    }
                    'g' | 'G' => {
                        let fv = __sh_atof(&arg);
                        let p2 = if p < 0 { 6 } else { p as usize };
                        format!("{:.*}", p2, fv)
                    }
                    _ => arg.clone(),
                };
                if w > piece.chars().count() {
                    let pad = w - piece.chars().count();
                    if left { piece = format!("{}{}", piece, " ".repeat(pad)); }
                    else if zero { piece = format!("{}{}", "0".repeat(pad), piece); }
                    else { piece = format!("{}{}", " ".repeat(pad), piece); }
                }
                out.push_str(&piece);
                continue;
            }
            out.push(c);
            i += 1;
        }
        if ai >= args.len() || ai == start_ai { break; }
    }
    out
}

fn __sh_spawn(cmd: &str, input: Option<&[u8]>) -> i32 {
    use std::process::Stdio;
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
        let _ = std::io::Write::flush(&mut std::io::stdout());
    }
    c.stdout(if want_out { Stdio::piped() } else { Stdio::inherit() });
    if let (None, Some(p)) = (&input, &stdin_path) {
        if let Ok(f) = std::fs::File::open(p) {
            c.stdin(Stdio::from(f));
        }
    }
    if input.is_some() { c.stdin(Stdio::piped()); }
    let Ok(mut ch) = c.spawn() else { return 1 };
    if let Some(data) = input {
        if let Some(mut si) = ch.stdin.take() { let _ = std::io::Write::write_all(&mut si, &data); }
    }
    let mut out = Vec::new();
    if let Some(mut so) = ch.stdout.take() {
        let _ = std::io::Read::read_to_end(&mut so, &mut out);
    }
    let rc = ch.wait().map(|s| s.code().unwrap_or(1)).unwrap_or(1);
    if !out.is_empty() { __sh_sink(&out); }
    rc
}

fn __sh_run(cmd: &str) -> i32 {
    __sh_spawn(cmd, None)
}

fn __sh_sink(b: &[u8]) {
    let mut used = false;
    __SH_OUTFILE_TL.with(|v| { if let Some(f) = v.borrow_mut().as_mut() { let _ = std::io::Write::write_all(f, b); used = true; } });
    if used { return; }
    if let Some(o) = __SH_OUT.lock().unwrap().as_mut() { o.extend_from_slice(b); return; }
    let _ = std::io::Write::write_all(&mut std::io::stdout(), b);
}

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    __SHV_s.with(|v| *v.borrow_mut() = "set".to_string());
    __SHV_emp.with(|v| *v.borrow_mut() = "".to_string());
    __SHV_un.with(|v| *v.borrow_mut() = "temp".to_string());
    __SHV_un.with(|v| *v.borrow_mut() = String::new());
    __SH_RC.store(0, Ordering::Relaxed);
    { let __sh_buf = {
__SH_RC.store(__sh_run(&format!("test {}", { let __sh_value = __SHV_un.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "set".to_string() } })), Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
} && {
print!("un-plus\n");
__SH_RC.store(0, Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
}; __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if !__sh_buf {
        print!("un-no\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    { let __sh_buf = {
__SH_RC.store(__sh_run(&format!("test {}", { let __sh_value = __SHV_emp.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "set".to_string() } })), Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
} && {
print!("emp-plus\n");
__SH_RC.store(0, Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
}; __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if !__sh_buf {
        print!("emp-no\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    { let __sh_buf = {
__SH_RC.store(__sh_run(&format!("test {}", { let __sh_value = __SHV_s.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "set".to_string() } })), Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
} && {
print!("s-plus\n");
__SH_RC.store(0, Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
}; __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if !__sh_buf {
        print!("s-no\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    { let __sh_buf = {
__SH_RC.store(__sh_run(&format!("test {}", { let __sh_value = std::env::var("never").unwrap_or_default(); if __sh_value.is_empty() { String::new() } else { "set".to_string() } })), Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
} && {
print!("never-plus\n");
__SH_RC.store(0, Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
}; __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if !__sh_buf {
        print!("never-no\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    __SH_RC.store(__sh_run(&format!("echo \"eval: [{}] [{}] [{}] [{}]\"", { let __sh_value = __SHV_un.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { String::new() } }, { let __sh_value = __SHV_emp.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { String::new() } }, { let __sh_value = __SHV_s.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { String::new() } }, { let __sh_value = std::env::var("never").unwrap_or_default(); if __sh_value.is_empty() { String::new() } else { String::new() } })), Ordering::Relaxed);
    // TODO(unsupported): param op -D
    // TODO(unsupported): param op -D
    // TODO(unsupported): param op -D
    // TODO(unsupported): param op -D
    __SH_RC.store(__sh_run(&format!("echo \"eval-dash: [{}] [{}] [{}] [{}]\"", __SHV_un.with(|v| v.borrow().clone()), __SHV_emp.with(|v| v.borrow().clone()), __SHV_s.with(|v| v.borrow().clone()), std::env::var("never").unwrap_or_default())), Ordering::Relaxed);
    __SH_RC.store(__sh_run(&format!("echo \"eval-colon: [{}] [{}] [{}] [{}]\"", { let __sh_value = __SHV_un.with(|v| v.borrow().clone()); if __sh_value.is_empty() { "C".to_string() } else { __sh_value.to_string() } }, { let __sh_value = __SHV_emp.with(|v| v.borrow().clone()); if __sh_value.is_empty() { "C".to_string() } else { __sh_value.to_string() } }, { let __sh_value = __SHV_s.with(|v| v.borrow().clone()); if __sh_value.is_empty() { "C".to_string() } else { __sh_value.to_string() } }, { let __sh_value = std::env::var("never").unwrap_or_default(); if __sh_value.is_empty() { "C".to_string() } else { __sh_value.to_string() } })), Ordering::Relaxed);
    __SHV_x.with(|v| *v.borrow_mut() = {
    let __cap_oldout = __SH_OUTFILE_TL.with(|v| v.borrow_mut().take());
    let __sh_savedout = __SH_OUT.lock().unwrap().take();
    *__SH_OUT.lock().unwrap() = Some(Vec::new());
    let __cap_oldin = __SH_STDIN.lock().unwrap().take();
    __sh_print_words(&[vec![__sh_printf("%s|", &vec![{ let __sh_value = __SHV_un.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "set".to_string() } }, { let __sh_value = __SHV_emp.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "set".to_string() } }, { let __sh_value = __SHV_s.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "set".to_string() } }, { let __sh_value = std::env::var("never").unwrap_or_default(); if __sh_value.is_empty() { String::new() } else { "set".to_string() } }])]], false, false);
    __SH_RC.store(0, Ordering::Relaxed);
    *__SH_STDIN.lock().unwrap() = __cap_oldin;
    let __sh_captured = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = __sh_savedout;
    __SH_OUTFILE_TL.with(|v| *v.borrow_mut() = __cap_oldout);
    let mut __sh_str = String::from_utf8_lossy(&__sh_captured).to_string();
    while __sh_str.ends_with('\n') { __sh_str.pop(); }
    __sh_str
});
    println!("cmdsub={}", __SHV_x.with(|v| v.borrow().clone()));
    __SH_RC.store(0, Ordering::Relaxed);
    let mut __sh_pbuf0: Vec<u8> = Vec::new();
    __SH_PIPESTATUS.lock().unwrap().clear();
    {
    let __sh_oldout1 = __SH_OUTFILE_TL.with(|v| v.borrow_mut().take());
    let __sh_savedout = __SH_OUT.lock().unwrap().take();
    *__SH_OUT.lock().unwrap() = Some(Vec::new());
    __sh_print_words(&[vec![format!("pipe:[{}][{}][{}][{}]\n", { let __sh_value = __SHV_un.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "set".to_string() } }, { let __sh_value = __SHV_emp.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "set".to_string() } }, { let __sh_value = __SHV_s.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "set".to_string() } }, { let __sh_value = std::env::var("never").unwrap_or_default(); if __sh_value.is_empty() { String::new() } else { "set".to_string() } })]], false, false);
    __SH_RC.store(0, Ordering::Relaxed);
    __sh_pbuf0 = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = __sh_savedout;
    __SH_OUTFILE_TL.with(|v| *v.borrow_mut() = __sh_oldout1);
    __SH_PIPESTATUS.lock().unwrap().push(__SH_RC.load(Ordering::Relaxed));
}
    __SH_RC.store(__sh_spawn("'cat'", Some(&__sh_pbuf0)), Ordering::Relaxed);
    __SH_PIPESTATUS.lock().unwrap().push(__SH_RC.load(Ordering::Relaxed));
    println!("sub:[{}][{}][{}][{}]", { let __sh_value = __SHV_un.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "set".to_string() } }, { let __sh_value = __SHV_emp.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "set".to_string() } }, { let __sh_value = __SHV_s.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "set".to_string() } }, { let __sh_value = std::env::var("never").unwrap_or_default(); if __sh_value.is_empty() { String::new() } else { "set".to_string() } });
    // TODO(unsupported): param op =U
    __SHV_ueq.with(|v| *v.borrow_mut() = format!("{}; echo \"eval-eq=[{}] un=[{}]\"", __SHV_un.with(|v| v.borrow().clone()), __SHV_ueq.with(|v| v.borrow().clone()), __SHV_un.with(|v| v.borrow().clone())));
    __SHV_ecol.with(|v| *v.borrow_mut() = format!("{}; echo \"eval-ceq=[{}] emp=[{}]\"", { let __sh_value = __SHV_emp.with(|v| v.borrow().clone()); if __sh_value.is_empty() { let __sh_default = "E".to_string(); __SHV_emp.with(|v| *v.borrow_mut() = __sh_default.clone()); __sh_default.clone() } else { __sh_value } }, __SHV_ecol.with(|v| v.borrow().clone()), __SHV_emp.with(|v| v.borrow().clone())));
    println!("final: [{}] [{}] [{}] [{}]", { let __sh_value = __SHV_un.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "".to_string() } }, { let __sh_value = __SHV_emp.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "".to_string() } }, { let __sh_value = __SHV_s.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "".to_string() } }, { let __sh_value = std::env::var("never").unwrap_or_default(); if __sh_value.is_empty() { String::new() } else { "".to_string() } });
    __SH_RC.store(0, Ordering::Relaxed);
    std::process::ExitCode::SUCCESS
}
// 5 construct(s) lowered to TODO markers