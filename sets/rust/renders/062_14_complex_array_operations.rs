thread_local! { #[allow(non_upper_case_globals)] static __SHV_array: std::cell::RefCell<Vec<String>> = const { std::cell::RefCell::new(Vec::new()) }; }

#[allow(non_upper_case_globals)]
fn main() {
    println!("{}", "Testing complex array operations...".to_string());
    __SHV_array.with(|v| *v.borrow_mut() = vec!["item1".to_string(), "item2".to_string(), "item3".to_string()]);
    __SHV_array.with(|v| { let mut b = v.borrow_mut(); for __w in vec!["item4".to_string()] { b.push(__w); } });
    println!("{}", format!("Array: {}", __SHV_array.with(|v| v.borrow().clone()).join(" ")));
    println!("{}", format!("Length: {}", __SHV_array.with(|v| v.borrow().len() as i64).to_string()));
    println!("{}", format!("First item: {}", { let __k: i64 = 0; let __n = __SHV_array.with(|v| v.borrow().len()) as i64; let __idx = if __k < 0 { __n + __k } else { __k }; __SHV_array.with(|v| v.borrow().get(__idx as usize).cloned().unwrap_or_default()) }));
}