static __SH_ARGV: std::sync::Mutex<Vec<String>> = std::sync::Mutex::new(Vec::new());

fn main() {
    let __new = vec!["a".to_string(), "b".to_string(), "c".to_string(), "d".to_string()]; *__SH_ARGV.lock().unwrap() = __new;
    println!("{}", { let __v = __SH_ARGV.lock().unwrap().clone(); let __o = ((3 - 1).max(0) as usize).min(__v.len()); let __l = if i64::MIN < 0 { __v.len().saturating_sub(__o) as i64 } else { i64::MIN }; let __e = ((__o as i64 + __l).max(__o as i64)).min(__v.len() as i64) as usize; let __e = __e.max(__o); __v[__o..__e].to_vec() }.join(" "));
}