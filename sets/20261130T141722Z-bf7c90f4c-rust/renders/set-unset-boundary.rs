use std::sync::atomic::Ordering;

static __SH_RC: std::sync::atomic::AtomicI32 = std::sync::atomic::AtomicI32::new(0);
static __SH_ARGV: std::sync::Mutex<Vec<String>> = std::sync::Mutex::new(Vec::new());
static __SH_OUT: std::sync::Mutex<Option<Vec<u8>>> = std::sync::Mutex::new(None);
thread_local! { static __SH_OUTFILE_TL: std::cell::RefCell<Option<std::fs::File>> = const { std::cell::RefCell::new(None) }; }
static __SH_STDIN: std::sync::Mutex<Option<Box<dyn std::io::Read + Send>>> = std::sync::Mutex::new(None);
static __SH_STDIN_PATH: std::sync::Mutex<Option<std::path::PathBuf>> = std::sync::Mutex::new(None);

thread_local! { #[allow(non_upper_case_globals)] static __SHV_e: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }
thread_local! { #[allow(non_upper_case_globals)] static __SHV_p: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }
thread_local! { #[allow(non_upper_case_globals)] static __SHV_q: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }

thread_local! { #[allow(non_upper_case_globals)] static __SHV_u: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }
thread_local! { #[allow(non_upper_case_globals)] static __SHV_v: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }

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

fn __sh_arg(i: usize) -> String {
    __SH_ARGV.lock().unwrap().get(i).cloned().unwrap_or_default()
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
    __SHV_v.with(|v| *v.borrow_mut() = "set".to_string());
    __SHV_e.with(|v| *v.borrow_mut() = "".to_string());
    __SH_RC.store(0, Ordering::Relaxed);
    println!("v: plus=[{}] alt=[{}] minus=[{}] def=[{}] colplus=[{}] colminus=[{}]", { let __sh_value = __SHV_v.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "".to_string() } }, { let __sh_value = __SHV_v.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "ALT".to_string() } }, __SHV_v.with(|v| v.borrow().clone()), { let __sh_value = __SHV_v.with(|v| v.borrow().clone()); if __sh_value.is_empty() { "DEF".to_string() } else { __sh_value.to_string() } }, { let __sh_value = __SHV_v.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "T".to_string() } }, { let __sh_value = __SHV_v.with(|v| v.borrow().clone()); if __sh_value.is_empty() { "TD".to_string() } else { __sh_value.to_string() } });
    println!("e: plus=[{}] alt=[{}] minus=[{}] def=[{}] colplus=[{}] colminus=[{}]", { let __sh_value = __SHV_e.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "".to_string() } }, { let __sh_value = __SHV_e.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "ALT".to_string() } }, __SHV_e.with(|v| v.borrow().clone()), { let __sh_value = __SHV_e.with(|v| v.borrow().clone()); if __sh_value.is_empty() { "DEF".to_string() } else { __sh_value.to_string() } }, { let __sh_value = __SHV_e.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "T".to_string() } }, { let __sh_value = __SHV_e.with(|v| v.borrow().clone()); if __sh_value.is_empty() { "TD".to_string() } else { __sh_value.to_string() } });
    println!("u: plus=[{}] alt=[{}] minus=[{}] def=[{}] colplus=[{}] colminus=[{}]", { let __sh_value = __SHV_u.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "".to_string() } }, { let __sh_value = __SHV_u.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "ALT".to_string() } }, __SHV_u.with(|v| v.borrow().clone()), { let __sh_value = __SHV_u.with(|v| v.borrow().clone()); if __sh_value.is_empty() { "DEF".to_string() } else { __sh_value.to_string() } }, { let __sh_value = __SHV_u.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "T".to_string() } }, { let __sh_value = __SHV_u.with(|v| v.borrow().clone()); if __sh_value.is_empty() { "TD".to_string() } else { __sh_value.to_string() } });
    __SH_RC.store(0, Ordering::Relaxed);
    { let __sh_buf = !{ let __sh_value = __SHV_v.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { String::new() } }.is_empty() && {
print!("vplus-true\n");
__SH_RC.store(0, Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
}; __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if !__sh_buf {
        print!("vplus-false\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    { let __sh_buf = !{ let __sh_value = __SHV_e.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { String::new() } }.is_empty() && {
print!("eplus-true\n");
__SH_RC.store(0, Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
}; __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if !__sh_buf {
        print!("eplus-false\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    { let __sh_buf = !{ let __sh_value = __SHV_u.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { String::new() } }.is_empty() && {
print!("uplus-true\n");
__SH_RC.store(0, Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
}; __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if !__sh_buf {
        print!("uplus-false\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    { let __sh_buf = !{ let __sh_value = __SHV_v.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "ALT".to_string() } }.is_empty() && {
print!("valt-true\n");
__SH_RC.store(0, Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
}; __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if !__sh_buf {
        print!("valt-false\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    { let __sh_buf = !{ let __sh_value = __SHV_e.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "ALT".to_string() } }.is_empty() && {
print!("ealt-true\n");
__SH_RC.store(0, Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
}; __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if !__sh_buf {
        print!("ealt-false\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    { let __sh_buf = !{ let __sh_value = __SHV_u.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "ALT".to_string() } }.is_empty() && {
print!("ualt-true\n");
__SH_RC.store(0, Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
}; __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if !__sh_buf {
        print!("ualt-false\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    // TODO(unsupported): param op -DEF
    { let __sh_buf = __SHV_v.with(|v| v.borrow().clone()) == "set".to_string(); __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if __sh_buf {
        print!("v-minus-value\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    // TODO(unsupported): param op -DEF
    { let __sh_buf = __SHV_e.with(|v| v.borrow().clone()) == "".to_string(); __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if __sh_buf {
        print!("e-minus-empty\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    // TODO(unsupported): param op -DEF
    { let __sh_buf = __SHV_u.with(|v| v.borrow().clone()) == "DEF".to_string(); __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if __sh_buf {
        print!("u-minus-default\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    { let __sh_buf = { let __sh_value = __SHV_v.with(|v| v.borrow().clone()); if __sh_value.is_empty() { "TD".to_string() } else { __sh_value.to_string() } } == "set".to_string(); __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if __sh_buf {
        print!("v-colonminus-value\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    { let __sh_buf = { let __sh_value = __SHV_e.with(|v| v.borrow().clone()); if __sh_value.is_empty() { "TD".to_string() } else { __sh_value.to_string() } } == "TD".to_string(); __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if __sh_buf {
        print!("e-colonminus-default\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    { let __sh_buf = { let __sh_value = __SHV_u.with(|v| v.borrow().clone()); if __sh_value.is_empty() { "TD".to_string() } else { __sh_value.to_string() } } == "TD".to_string(); __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if __sh_buf {
        print!("u-colonminus-default\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    let rv = { let __sh_value = __SHV_v.with(|v| v.borrow().clone()); if __sh_value.is_empty() { let __sh_default = "VD".to_string(); __SHV_v.with(|v| *v.borrow_mut() = __sh_default.clone()); __sh_default.clone() } else { __sh_value } };
    __SH_RC.store(0, Ordering::Relaxed);
    println!("v-eq=[{}] v=[{}]", rv.clone(), __SHV_v.with(|v| v.borrow().clone()));
    __SH_RC.store(0, Ordering::Relaxed);
    let re = { let __sh_value = __SHV_e.with(|v| v.borrow().clone()); if __sh_value.is_empty() { let __sh_default = "ED".to_string(); __SHV_e.with(|v| *v.borrow_mut() = __sh_default.clone()); __sh_default.clone() } else { __sh_value } };
    __SH_RC.store(0, Ordering::Relaxed);
    println!("e-eq=[{}] e=[{}]", re.clone(), __SHV_e.with(|v| v.borrow().clone()));
    __SH_RC.store(0, Ordering::Relaxed);
    let ru = { let __sh_value = __SHV_u.with(|v| v.borrow().clone()); if __sh_value.is_empty() { let __sh_default = "UD".to_string(); __SHV_u.with(|v| *v.borrow_mut() = __sh_default.clone()); __sh_default.clone() } else { __sh_value } };
    __SH_RC.store(0, Ordering::Relaxed);
    println!("u-eq=[{}] u=[{}]", ru.clone(), __SHV_u.with(|v| v.borrow().clone()));
    __SH_RC.store(0, Ordering::Relaxed);
    let rv2 = { let __sh_value = __SHV_v.with(|v| v.borrow().clone()); if __sh_value.is_empty() { let __sh_default = "VT".to_string(); __SHV_v.with(|v| *v.borrow_mut() = __sh_default.clone()); __sh_default.clone() } else { __sh_value } };
    __SH_RC.store(0, Ordering::Relaxed);
    println!("v-ceq=[{}] v=[{}]", rv2.clone(), __SHV_v.with(|v| v.borrow().clone()));
    __SH_RC.store(0, Ordering::Relaxed);
    let re2 = { let __sh_value = __SHV_e.with(|v| v.borrow().clone()); if __sh_value.is_empty() { let __sh_default = "ET".to_string(); __SHV_e.with(|v| *v.borrow_mut() = __sh_default.clone()); __sh_default.clone() } else { __sh_value } };
    __SH_RC.store(0, Ordering::Relaxed);
    println!("e-ceq=[{}] e=[{}]", re2.clone(), __SHV_e.with(|v| v.borrow().clone()));
    __SH_RC.store(0, Ordering::Relaxed);
    let ru2 = { let __sh_value = __SHV_u.with(|v| v.borrow().clone()); if __sh_value.is_empty() { let __sh_default = "UT".to_string(); __SHV_u.with(|v| *v.borrow_mut() = __sh_default.clone()); __sh_default.clone() } else { __sh_value } };
    __SH_RC.store(0, Ordering::Relaxed);
    println!("u-ceq=[{}] u=[{}]", ru2.clone(), __SHV_u.with(|v| v.borrow().clone()));
    __SHV_p.with(|v| *v.borrow_mut() = __sh_arg(0));
    __SH_RC.store(0, Ordering::Relaxed);
    println!("p(absent): plus=[{}] alt=[{}] minus=[{}] def=[{}]", { let __sh_value = __SHV_p.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "".to_string() } }, { let __sh_value = __SHV_p.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "ALT".to_string() } }, __SHV_p.with(|v| v.borrow().clone()), { let __sh_value = __SHV_p.with(|v| v.borrow().clone()); if __sh_value.is_empty() { "DEF".to_string() } else { __sh_value.to_string() } });
    __SH_RC.store(0, Ordering::Relaxed);
    { let __sh_buf = !{ let __sh_value = __SHV_p.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "set".to_string() } }.is_empty() && {
print!("p-plus-set\n");
__SH_RC.store(0, Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
}; __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if !__sh_buf {
        print!("p-plus-unset\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    let __sh_newargv = vec!["ARG".to_string()]; *__SH_ARGV.lock().unwrap() = __sh_newargv;
    __SHV_q.with(|v| *v.borrow_mut() = __sh_arg(0));
    __SH_RC.store(0, Ordering::Relaxed);
    println!("q(present): plus=[{}] alt=[{}] minus=[{}] def=[{}]", { let __sh_value = __SHV_q.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "".to_string() } }, { let __sh_value = __SHV_q.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "ALT".to_string() } }, __SHV_q.with(|v| v.borrow().clone()), { let __sh_value = __SHV_q.with(|v| v.borrow().clone()); if __sh_value.is_empty() { "DEF".to_string() } else { __sh_value.to_string() } });
    __SH_RC.store(0, Ordering::Relaxed);
    { let __sh_buf = !{ let __sh_value = __SHV_q.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "set".to_string() } }.is_empty() && {
print!("q-plus-set\n");
__SH_RC.store(0, Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
}; __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if !__sh_buf {
        print!("q-plus-unset\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    { let __sh_buf = {
__SH_RC.store(__sh_run(&format!("test {}", { let __sh_value = __SHV_v.with(|v| v.borrow().clone()); if __sh_value.is_empty() { String::new() } else { "set".to_string() } })), Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
} && {
print!("eval-plus-set\n");
__SH_RC.store(0, Ordering::Relaxed);
__SH_RC.load(Ordering::Relaxed) == 0
}; __SH_RC.store(if __sh_buf { 0 } else { 1 }, Ordering::Relaxed); if !__sh_buf {
        print!("eval-plus-unset\n");
        __SH_RC.store(0, Ordering::Relaxed);
    }
    }
    println!("final v=[{}] e=[{}] u=[{}]", __SHV_v.with(|v| v.borrow().clone()), __SHV_e.with(|v| v.borrow().clone()), __SHV_u.with(|v| v.borrow().clone()));
    __SH_RC.store(0, Ordering::Relaxed);
    std::process::ExitCode::SUCCESS
}
// 3 construct(s) lowered to TODO markers