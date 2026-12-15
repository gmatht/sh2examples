use std::sync::atomic::{AtomicBool, Ordering};
use std::cell::RefCell;
use std::collections::BTreeMap;

static __SH_ARITH_ERR: AtomicBool = AtomicBool::new(false);

fn __sh_arith_str_norc(v: String) -> String {
    if __SH_ARITH_ERR.swap(false, Ordering::Relaxed) { String::new() } else { v }
}

fn main() -> std::process::ExitCode {
    let __SHV_array: RefCell<Vec<String>> = RefCell::new(Vec::new());
    let __SHV_matrix: RefCell<BTreeMap<String, String>> = RefCell::new(BTreeMap::new());
    let index = 0i64;
    let x = 0i64;
    let y = 0i64;
    let z = 0i64;
    { __SHV_matrix.borrow_mut().insert("0,0".to_string(), __sh_arith_str_norc((((x + y) * z)).to_string())); };
    { __SHV_matrix.borrow_mut().insert("1,1".to_string(), __SHV_array.borrow().get(index as usize).cloned().unwrap_or_default()); };
    { __SHV_matrix.borrow_mut().insert("2,2".to_string(), String::new()); };
    { __SHV_matrix.borrow_mut().insert("3,3".to_string(), __SHV_array.borrow().len().to_string()); };
    print!("Matrix assignments completed\n");
    std::process::ExitCode::SUCCESS
}
