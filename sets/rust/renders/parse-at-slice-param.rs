static __SH_ARGV: std::sync::Mutex<Vec<String>> = std::sync::Mutex::new(Vec::new());

fn __sh_arg(i: usize) -> String {
    __SH_ARGV.lock().unwrap().get(i).cloned().unwrap_or_default()
}

fn main() {
    let __new = [vec![__sh_arg(0)], vec![std::env::var("tempfile").unwrap_or_default()], { let __v = __SH_ARGV.lock().unwrap().clone(); let __o = ((3 - 1).max(0) as usize).min(__v.len()); let __l = if i64::MIN < 0 { __v.len().saturating_sub(__o) as i64 } else { i64::MIN }; let __e = ((__o as i64 + __l).max(__o as i64)).min(__v.len() as i64) as usize; let __e = __e.max(__o); __v[__o..__e].to_vec() }].concat(); *__SH_ARGV.lock().unwrap() = __new;
    println!("{}", { let __v = __SH_ARGV.lock().unwrap().clone(); let __o = ((1 - 1).max(0) as usize).min(__v.len()); let __l = if i64::MIN < 0 { __v.len().saturating_sub(__o) as i64 } else { i64::MIN }; let __e = ((__o as i64 + __l).max(__o as i64)).min(__v.len() as i64) as usize; let __e = __e.max(__o); __v[__o..__e].to_vec() }.join(" "));
}