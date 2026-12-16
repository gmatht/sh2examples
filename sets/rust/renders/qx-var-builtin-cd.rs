use std::sync::{atomic::{AtomicBool, Ordering}, Mutex};

static __SH_OUT: Mutex<Option<Vec<u8>>> = Mutex::new(None);

static __SH_ARITH_WORD_FAIL: AtomicBool = AtomicBool::new(false);

fn __sh_dirname_args(argv: &[String]) -> Option<String> {
    if argv.is_empty() {
        eprintln!("dirname: missing operand\nTry 'dirname --help' for more information.");
        return None;
    }
    let mut out: Vec<String> = Vec::new();
    for p in argv {
        if p.is_empty() {
            out.push(".".to_string());
            continue;
        }
        let t = p.trim_end_matches('/');
        if t.is_empty() {
            out.push("/".to_string());
            continue;
        }
        out.push(match t.rfind('/') {
            None => ".".to_string(),
            Some(i) => {
                let d = t[..i].trim_end_matches('/');
                if d.is_empty() { "/".to_string() } else { d.to_string() }
            }
        });
    }
    Some(out.join("\n"))
}

fn __sh_sink(b: &[u8]) {
    if let Some(o) = __SH_OUT.lock().unwrap().as_mut() { o.extend_from_slice(b); }
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let script_dir = {
    let __sh_savedout = __SH_OUT.lock().unwrap().replace(Vec::new());
    { let __sh_buf = { let __sh_res = std::env::set_current_dir(match __sh_dirname_args(&vec![std::env::args().next().unwrap_or_default()]) { Some(__sh_ch) => {  __sh_ch } None => {  String::new() } }); __sh_res.is_ok() };  if __sh_buf {
        {if !__SH_ARITH_WORD_FAIL.swap(false, Ordering::Relaxed){__sh_sink((std::env::current_dir().map(|p| p.display().to_string()).unwrap_or_default()).as_bytes());
        __sh_sink(b"\n");
        }};
    }
    }
    let __sh_captured = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = __sh_savedout;
    let mut __sh_str = String::from_utf8_lossy(&__sh_captured).to_string();
    while __sh_str.ends_with('\n') { __sh_str.pop(); }
    __sh_str
};
    println!("{}", script_dir);
    std::process::ExitCode::SUCCESS
}
