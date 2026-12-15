use std::sync::Mutex;
use std::cell::RefCell;
use std::collections::BTreeMap;

static __SH_OUT: Mutex<Option<Vec<u8>>> = Mutex::new(None);
thread_local! {
static __SHV_sorted: RefCell<Vec<String>> = const { RefCell::new(Vec::new()) };
}

fn __sh_exec_child(mut c: std::process::Command, input: Option<&[u8]>) -> (Vec<u8>, i32) {
    use std::io::Write;
    use std::process::Stdio;
    if __SH_OUT.lock().unwrap().is_some() { c.stdout(Stdio::piped()); } else { let _ = std::io::stdout().flush(); }
    if input.is_some() { c.stdin(Stdio::piped()); }
    let Ok(mut ch) = c.spawn() else { return (Vec::new(), 1) };
    if let (Some(d), Some(mut si)) = (input, ch.stdin.take()) { let _ = si.write_all(d); }
    ch.wait_with_output().map_or((Vec::new(), 1), |o| (o.stdout, o.status.code().unwrap_or(1)))
}
fn __sh_spawn(cmd: &str, input: Option<&[u8]>) -> i32 {
    let mut c = std::process::Command::new("bash");
    c.args(["-c", cmd]);
    let (out, rc) = __sh_exec_child(c, input);
    __sh_sink(&out);
    rc
}
fn __sh_split_ifs(s: &str, ifs: &str) -> Vec<String> {
    if ifs.is_empty() { return vec![s.to_string()]; }
    let sep = |c: char| ifs.contains(c);
    let ws = ifs.chars().all(|c| matches!(c, ' ' | '\t' | '\n'));
    let body = s.trim_start_matches(sep);
    if body.is_empty() { return Vec::new(); }
    let mut out: Vec<String> = body.split(sep).map(str::to_string).collect();
    if ws { out.retain(|w| !w.is_empty()); }
    else if out.last().map_or(false, |w| w.is_empty()) { out.pop(); }
    out
}
fn __sh_sink(b: &[u8]) {
    if let Some(o) = __SH_OUT.lock().unwrap().as_mut() { o.extend_from_slice(b); return; }
    let _ = std::io::Write::write_all(&mut std::io::stdout(), b);
}

fn main() -> std::process::ExitCode {
    let __SHV_IFS: RefCell<String> = RefCell::new(" \t\n".to_string());
    let __SHV_config: RefCell<BTreeMap<String, String>> = RefCell::new(BTreeMap::new());
    { __SHV_config.borrow_mut().insert("user".to_string(), "admin".to_string()); };
    { __SHV_config.borrow_mut().insert("host".to_string(), "localhost".to_string()); };
    { __SHV_config.borrow_mut().insert("port".to_string(), "8080".to_string()); };
    *__SHV_IFS.borrow_mut() = "\n".to_string();
    __SHV_sorted.with(|v| *v.borrow_mut() = __sh_split_ifs(&{
    let __sh_savedout = __SH_OUT.lock().unwrap().replace(Vec::new());
    let _ = __sh_spawn("'sort'",Some(format!("{}\n", { let mut __sh_values = __SHV_config.borrow().values().cloned().collect::<Vec<String>>(); __sh_values.sort(); __sh_values.join(" ") }).as_bytes())); 
    let __sh_captured = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = __sh_savedout;
    let mut __sh_str = String::from_utf8_lossy(&__sh_captured).to_string();
    while __sh_str.ends_with('\n') { __sh_str.pop(); }
    __sh_str
}, &__SHV_IFS.borrow().clone()));
    println!("Config: {}", __SHV_sorted.with(|v| v.borrow().clone()).join(" "));
    std::process::ExitCode::SUCCESS
}
