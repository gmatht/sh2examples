use std::sync::Mutex;

static __SH_OUT: Mutex<Option<Vec<u8>>> = Mutex::new(None);

fn __sh_sink(b: &[u8]) {
    if let Some(o) = __SH_OUT.lock().unwrap().as_mut() { o.extend_from_slice(b); }
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn __sh_native_sed(pat: &str, rep: &str, glob: bool, input: Option<&[u8]>, file: &str) -> (Vec<u8>, i32) {
    let data: Vec<u8> = match input { Some(b) => b.to_vec(), None => match std::fs::read(file) { Ok(b) => b, Err(e) => { let es = e.to_string(); eprint!("sed: can't read {}: {}\n", file, es.split(" (os error").next().unwrap_or(&es)); return (Vec::new(), 2); } } };
    let p = pat.as_bytes(); if p.is_empty() { return (data, 0); } let mut out: Vec<u8> = Vec::new();
    for seg in data.split_inclusive(|&b| b == b'\n') {
        let (line, nl) = if seg.last() == Some(&b'\n') { (&seg[..seg.len() - 1], true) } else { (seg, false) };
        let mut i = 0; let mut done = false;
        while i + p.len() <= line.len() { if !done && &line[i..i + p.len()] == p { out.extend_from_slice(rep.as_bytes()); i += p.len(); done = !glob; } else { out.push(line[i]); i += 1; } }
        out.extend_from_slice(&line[i..]); if nl { out.push(b'\n'); }
    }
    (out, 0)
}

fn main() -> std::process::ExitCode {
    let x = {
    let __sh_savedout = __SH_OUT.lock().unwrap().replace(Vec::new());
    let mut __sh_pbuf0: Vec<u8> = Vec::new();
    {
    let __sh_savedout = __SH_OUT.lock().unwrap().replace(Vec::new());
    __sh_sink("foo\n".as_bytes());
    __sh_pbuf0 = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = __sh_savedout;
}
    let _ = { let __sh_nb = __sh_native_sed("foo", "bar", false, Some(&__sh_pbuf0), ""); __sh_sink(&__sh_nb.0); __sh_nb.1 }; 
    let __sh_captured = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = __sh_savedout;
    let mut __sh_str = String::from_utf8_lossy(&__sh_captured).to_string();
    while __sh_str.ends_with('\n') { __sh_str.pop(); }
    __sh_str
};
    println!("{}", x);
    std::process::ExitCode::SUCCESS
}
