use std::sync::Mutex;
use std::cell::{Cell, RefCell};

static __SH_OUT: Mutex<Option<Vec<u8>>> = Mutex::new(None);

fn __sh_exec_child(mut c: std::process::Command, input: Option<&[u8]>) -> (Vec<u8>, i32) {
    use std::io::Write;
    use std::process::Stdio;
    if __SH_OUT.lock().unwrap().is_some() { c.stdout(Stdio::piped()); } else { let _ = std::io::stdout().flush(); }
    if input.is_some() { c.stdin(Stdio::piped()); }
    let Ok(mut ch) = c.spawn() else { return (Vec::new(), 1) };
    if let (Some(d), Some(mut si)) = (input, ch.stdin.take()) { let _ = si.write_all(d); }
    ch.wait_with_output().map_or((Vec::new(), 1), |o| (o.stdout, o.status.code().unwrap_or(1)))
}
fn __sh_split_words(s: &str) -> Vec<String> {
    s.split(|c: char| c == ' ' || c == '\t' || c == '\n').filter(|w| !w.is_empty()).map(str::to_string).collect()
}
fn __sh_sink(b: &[u8]) {
    if let Some(o) = __SH_OUT.lock().unwrap().as_mut() { o.extend_from_slice(b); return; }
    let _ = std::io::Write::write_all(&mut std::io::stdout(), b);
}

fn main() -> std::process::ExitCode {
    let __SHV_f: RefCell<String> = RefCell::new(String::new());
    let __sh_items1 = __sh_split_words(&{
    let __sh_savedout = __SH_OUT.lock().unwrap().replace(Vec::new());
    let mut __sh_pbuf0: Vec<u8> = Vec::new();
    let _ = {let mut c = std::process::Command::new("bash");
    c.args(["-c", &format!("{}|{}", "'cmd'", "'awk' '{print $1}'")]);
    let (out, rc) = __sh_exec_child(c, Some(&__sh_pbuf0));
    __sh_sink(&out);
    rc}; 
    let __sh_captured = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = __sh_savedout;
    let mut __sh_str = String::from_utf8_lossy(&__sh_captured).to_string();
    while __sh_str.ends_with('\n') { __sh_str.pop(); }
    __sh_str
});
    let mut __sh_index2: usize = 0;
    loop {
    if !(__sh_index2 < __sh_items1.len()) { break; }
        *__SHV_f.borrow_mut() = __sh_items1[__sh_index2].clone();
        println!("{}", &*__SHV_f.borrow());
        
    __sh_index2 += 1;
    }
    std::process::ExitCode::from(0 as u8)
}
