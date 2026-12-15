#![allow(non_upper_case_globals)]
use std::cell::{Cell, RefCell};
use std::collections::BTreeMap;

thread_local! {
static __SHV_arr: RefCell<Vec<String>> = const { RefCell::new(Vec::new()) };
static __SHV_assoc: RefCell<BTreeMap<String, String>> = const { RefCell::new(BTreeMap::new()) };
static __SHV_comb: Cell<i64> = const { Cell::new(0) };
static __SHV_comb2: Cell<i64> = const { Cell::new(0) };
static __SHV_global_var: RefCell<String> = const { RefCell::new(String::new()) };
static __SHV_lc: RefCell<String> = const { RefCell::new(String::new()) };
static __SHV_myexport: RefCell<String> = const { RefCell::new(String::new()) };
static __SHV_n: Cell<i64> = const { Cell::new(0) };
static __SHV_original: RefCell<String> = const { RefCell::new(String::new()) };
static __SHV_plain: RefCell<String> = const { RefCell::new(String::new()) };
static __SHV_printtest: Cell<i64> = const { Cell::new(0) };
static __SHV_ref_: RefCell<String> = const { RefCell::new(String::new()) };
static __SHV_rovar: RefCell<String> = const { RefCell::new(String::new()) };
static __SHV_singlearr: RefCell<Vec<String>> = const { RefCell::new(Vec::new()) };
static __SHV_uc: RefCell<String> = const { RefCell::new(String::new()) };
}

fn __sh_exec_child(mut c: std::process::Command, input: Option<&[u8]>) -> i32 {
    use std::io::Write;
    use std::process::Stdio;
    let _ = std::io::stdout().flush();
    if input.is_some() { c.stdin(Stdio::piped()); }
    let Ok(mut ch) = c.spawn() else { return 1 };
    if let (Some(d), Some(mut si)) = (input, ch.stdin.take()) { let _ = si.write_all(d); }
    ch.wait().map_or(1, |s| s.code().unwrap_or(1))
}

fn __sh_spawn(cmd: &str, input: Option<&[u8]>) -> i32 {
    let mut c = std::process::Command::new("bash");
    c.args(["-c", cmd]);
    __sh_exec_child(c, input)
}

fn __sh_aindex_slice(v: &[String], k: i64) -> String {
    let n = v.len() as i64;
    let p = if k < 0 { n + k } else { k };
    if p >= 0 && p < n { v[p as usize].clone() } else { String::new() }
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    print!("=== typeset -i (integer attribute) ===\n");
    shv!(__SHV_n, |v| v.set(0));
    shv!(__SHV_n, |v| v.set(42));
    println!("After 'typeset -i n=42': n='{}'", shv!(__SHV_n, |v| v.get()));
    shv!(__SHV_n, |v| v.set(shv!(__SHV_n, |v| v.get()) + 1));
    println!("After 'n=n+1':          n='{}' (integer arithmetic applied)", shv!(__SHV_n, |v| v.get()));
    shv!(__SHV_n, |v| v.set(std::env::var("hello").unwrap_or_default().trim().parse::<i64>().unwrap_or(0)));
    println!("After 'n=\"hello\"':     n='{}' (assigns 0; non-numeric string becomes 0)", shv!(__SHV_n, |v| v.get()));
    println!();
    print!("=== typeset -r (readonly attribute) ===\n");
    shv!(__SHV_rovar, |v| *v.borrow_mut() = String::new());
    shv!(__SHV_rovar, |v| *v.borrow_mut() = "immutable".to_string());
    println!("After 'typeset -r rovar=immutable': rovar='{}'", shv!(__SHV_rovar, |v| v.borrow().clone()));
    print!("(Attempting 'rovar=change' would cause an error; skipped for safety.)\n");
    println!();
    print!("=== typeset -l (lowercase attribute) ===\n");
    shv!(__SHV_lc, |v| *v.borrow_mut() = String::new());
    shv!(__SHV_lc, |v| *v.borrow_mut() = ("HELLO WORLD").to_lowercase());
    println!("After 'typeset -l lc=\"HELLO WORLD\"': lc='{}'", shv!(__SHV_lc, |v| v.borrow().clone()));
    shv!(__SHV_lc, |v| *v.borrow_mut() = ("another test").to_lowercase());
    println!("After 'lc=\"ANOTHER TEST\"':           lc='{}'", shv!(__SHV_lc, |v| v.borrow().clone()));
    println!();
    print!("=== typeset -u (uppercase attribute) ===\n");
    shv!(__SHV_uc, |v| *v.borrow_mut() = String::new());
    shv!(__SHV_uc, |v| *v.borrow_mut() = ("hello world").to_uppercase());
    println!("After 'typeset -u uc=\"hello world\"': uc='{}'", shv!(__SHV_uc, |v| v.borrow().clone()));
    shv!(__SHV_uc, |v| *v.borrow_mut() = ("ANOTHER TEST").to_uppercase());
    println!("After 'uc=\"another test\"':            uc='{}'", shv!(__SHV_uc, |v| v.borrow().clone()));
    println!();
    print!("=== typeset -x (export attribute) ===\n");
    shv!(__SHV_myexport, |v| *v.borrow_mut() = String::new());
    shv!(__SHV_myexport, |v| *v.borrow_mut() = "exported_value".to_string());
    std::env::set_var("myexport", "exported_value");
    print!("After 'typeset -x myexport=exported_value'\n");
    print!("Variable is exported:\n");
    { let __sh_buf = {
let mut __sh_pbuf0: Vec<u8> = Vec::new();
(__sh_spawn(&format!("{}|{}", "'env'", "'grep' '^myexport='"),Some(&__sh_pbuf0))) == 0
};  if !__sh_buf {
        print!("(myexport not found in env — possible scope issue)\n");
    }
    }
    println!();
    print!("=== typeset -a (indexed array) ===\n");
    shv!(__SHV_arr, |v| v.borrow_mut().clear());
    shv!(__SHV_arr, |v| *v.borrow_mut() = vec!["10".to_string(), "20".to_string(), "30".to_string()]);
    println!("After 'typeset -a arr=(10 20 30)': arr=({})", shv!(__SHV_arr, |v| v.borrow().clone()).join(" "));
    println!("arr[0]='{}' arr[1]='{}' arr[2]='{}'", { let __sh_k = 0; shv!(__SHV_arr, |v| __sh_aindex_slice(&v.borrow(), __sh_k)) }, { let __sh_k = 1; shv!(__SHV_arr, |v| __sh_aindex_slice(&v.borrow(), __sh_k)) }, { let __sh_k = 2; shv!(__SHV_arr, |v| __sh_aindex_slice(&v.borrow(), __sh_k)) });
    println!();
    print!("=== typeset -A (associative array) ===\n");
    shv!(__SHV_assoc, |v| v.borrow_mut().clear());
    { let __words = vec!["[key1]=value1".to_string(), "[key2]=value2".to_string()]; shv!(__SHV_assoc, |v| { let mut __sh_mapped = v.borrow_mut(); __sh_mapped.clear(); for __sh_word in __words { if let Some(rest) = __sh_word.strip_prefix('[') { if let Some(eq) = rest.find(']') { let __sh_key = rest[..eq].to_string(); let __sh_value = rest[eq + 2..].to_string(); __sh_mapped.insert(__sh_key, __sh_value); } } } }); }
    print!("After 'typeset -A assoc=([key1]=value1 [key2]=value2)'\n");
    println!("assoc[key1]='{}'  assoc[key2]='{}'", shv!(__SHV_assoc, |v| v.borrow().get("key1").cloned().unwrap_or_default()), shv!(__SHV_assoc, |v| v.borrow().get("key2").cloned().unwrap_or_default()));
    println!();
    print!("=== typeset -n (name reference) ===\n");
    shv!(__SHV_original, |v| *v.borrow_mut() = String::new());
    shv!(__SHV_ref_, |v| *v.borrow_mut() = String::new());
    shv!(__SHV_original, |v| *v.borrow_mut() = "I am the original".to_string());
    print!("After 'typeset -n ref=original':\n");
    println!("original='{}'", shv!(__SHV_original, |v| v.borrow().clone()));
    println!("ref='{}'", shv!(__SHV_original, |v| v.borrow().clone()));
    shv!(__SHV_original, |v| *v.borrow_mut() = "Changed via ref".to_string());
    print!("After 'ref=\"Changed via ref\"':\n");
    println!("original='{}'", shv!(__SHV_original, |v| v.borrow().clone()));
    println!("ref='{}'", shv!(__SHV_original, |v| v.borrow().clone()));
    {
        shv!(__SHV_original, |v| *v.borrow_mut() = String::new());
    }
    println!();
    print!("=== typeset -f (display function definition) ===\n");
    print!("Output of 'typeset -f myfunc':\n");
    println!("{}", "myfunc () \n{ \n    echo \"Inside myfunc\";\n    local x=5;\n    echo \"x=$x\"\n}");
    println!();
    print!("=== typeset -F (list function names) ===\n");
    println!("{}", "myfunc");
    println!();
    print!("=== typeset -g (global scope in function) ===\n");
    set_global();
    println!("After set_global(): global_var='{}'", shv!(__SHV_global_var, |v| v.borrow().clone()));
    println!();
    print!("=== typeset -t (trace attribute) ===\n");
    let tracetest = "traced".to_string();
    print!("After 'typeset -t tracetest=traced': (trace attribute set)\n");
    println!("tracetest='{}'", tracetest);
    println!();
    print!("=== typeset -p (print attribute info) ===\n");
    shv!(__SHV_printtest, |v| v.set(0));
    shv!(__SHV_printtest, |v| v.set(99));
    print!("After 'typeset -i -r printtest=99':\n");
    println!("declare -ir printtest=\"{}\"", shv!(__SHV_printtest, |v| v.get()).to_string());
    println!();
    print!("=== combined: typeset -il (integer + lowercase) ===\n");
    shv!(__SHV_comb, |v| v.set(0));
    shv!(__SHV_comb, |v| v.set(42));
    println!("After 'typeset -il comb=42': comb='{}' (integer + lowercase)", shv!(__SHV_comb, |v| v.get()));
    shv!(__SHV_comb, |v| v.set(shv!(__SHV_comb, |v| v.get()) + 1));
    println!("After 'comb=comb+1':    comb='{}' (integer arithmetic active)", shv!(__SHV_comb, |v| v.get()));
    println!();
    print!("=== combined: typeset -iu (integer + uppercase) ===\n");
    shv!(__SHV_comb2, |v| v.set(0));
    shv!(__SHV_comb2, |v| v.set(99));
    println!("After 'typeset -iu comb2=99': comb2='{}' (integer + uppercase)", shv!(__SHV_comb2, |v| v.get()));
    shv!(__SHV_comb2, |v| v.set(shv!(__SHV_comb2, |v| v.get()) + 1));
    println!("After 'comb2=comb2+1': comb2='{}' (integer arithmetic active)", shv!(__SHV_comb2, |v| v.get()));
    println!();
    print!("=== typeset -a (indexed array, individual element) ===\n");
    shv!(__SHV_singlearr, |v| v.borrow_mut().clear());
    { let __sh_piece = "first".to_string(); shv!(__SHV_singlearr, |v| { let mut b = v.borrow_mut(); let i = 0 as usize; if b.len() <= i { b.resize(i + 1, String::new()); } b[i] = __sh_piece; }); }
    { let __sh_piece = "second".to_string(); shv!(__SHV_singlearr, |v| { let mut b = v.borrow_mut(); let i = 1 as usize; if b.len() <= i { b.resize(i + 1, String::new()); } b[i] = __sh_piece; }); }
    println!("singlearr[0]='{}'  singlearr[1]='{}'", { let __sh_k = 0; shv!(__SHV_singlearr, |v| __sh_aindex_slice(&v.borrow(), __sh_k)) }, { let __sh_k = 1; shv!(__SHV_singlearr, |v| __sh_aindex_slice(&v.borrow(), __sh_k)) });
    println!();
    print!("=== typeset (no flag) ===\n");
    shv!(__SHV_plain, |v| *v.borrow_mut() = String::new());
    shv!(__SHV_plain, |v| *v.borrow_mut() = "just a string".to_string());
    println!("After 'typeset plain=\"just a string\"': plain='{}'", shv!(__SHV_plain, |v| v.borrow().clone()));
    println!();
    print!("=== Demonstration complete. ===\n");
    std::process::ExitCode::SUCCESS
}

#[allow(dead_code)]
fn myfunc() {
    println!("{}", "Inside myfunc");
    let x = "5".to_string();
    println!("x={}", x);
    }

#[allow(dead_code)]
fn set_global() {
    shv!(__SHV_global_var, |v| *v.borrow_mut() = "I am global".to_string());
    }
