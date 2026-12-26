thread_local! { #[allow(non_upper_case_globals)] static __SHV_first_half: std::cell::RefCell<Vec<String>> = const { std::cell::RefCell::new(Vec::new()) }; }
thread_local! { #[allow(non_upper_case_globals)] static __SHV_last_half: std::cell::RefCell<Vec<String>> = const { std::cell::RefCell::new(Vec::new()) }; }
thread_local! { #[allow(non_upper_case_globals)] static __SHV_middle: std::cell::RefCell<Vec<String>> = const { std::cell::RefCell::new(Vec::new()) }; }
thread_local! { #[allow(non_upper_case_globals)] static __SHV_numbers: std::cell::RefCell<Vec<i64>> = const { std::cell::RefCell::new(Vec::new()) }; }

#[allow(non_upper_case_globals)]
fn main() {
    __SHV_numbers.with(|v| *v.borrow_mut() = vec![1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
    __SHV_middle.with(|v| *v.borrow_mut() = vec![{ let __v = __SHV_numbers.with(|v| v.borrow().iter().map(|n| n.to_string()).collect::<Vec<String>>()); let __o = if 3 < 0 { (__v.len() as i64 + 3).max(0) } else { 3 } as usize; let __o = __o.min(__v.len()); let __l = if 4 < 0 { __v.len() as i64 - __o as i64 } else { 4 };                          let __s = __o.max(0) as usize; let __e = ((__s as i64 + __l).max(__s as i64)).min(__v.len() as i64) as usize; let __e = __e.max(__s);                          __v[__s..__e].join(" ") }]);
    __SHV_first_half.with(|v| *v.borrow_mut() = vec![{ let __v = __SHV_numbers.with(|v| v.borrow().iter().map(|n| n.to_string()).collect::<Vec<String>>()); let __o = if 0 < 0 { (__v.len() as i64 + 0).max(0) } else { 0 } as usize; let __o = __o.min(__v.len()); let __l = if 5 < 0 { __v.len() as i64 - __o as i64 } else { 5 };                          let __s = __o.max(0) as usize; let __e = ((__s as i64 + __l).max(__s as i64)).min(__v.len() as i64) as usize; let __e = __e.max(__s);                          __v[__s..__e].join(" ") }]);
    __SHV_last_half.with(|v| *v.borrow_mut() = vec![{ let __v = __SHV_numbers.with(|v| v.borrow().iter().map(|n| n.to_string()).collect::<Vec<String>>()); let __o = if 5 < 0 { (__v.len() as i64 + 5).max(0) } else { 5 } as usize; let __o = __o.min(__v.len()); let __l = if i64::MIN < 0 { __v.len() as i64 - __o as i64 } else { i64::MIN };                          let __s = __o.max(0) as usize; let __e = ((__s as i64 + __l).max(__s as i64)).min(__v.len() as i64) as usize; let __e = __e.max(__s);                          __v[__s..__e].join(" ") }]);
    println!("{}", format!("Middle: {}", __SHV_middle.with(|v| v.borrow().clone()).join(" ")));
    println!("{}", format!("First half: {}", __SHV_first_half.with(|v| v.borrow().clone()).join(" ")));
    println!("{}", format!("Last half: {}", __SHV_last_half.with(|v| v.borrow().clone()).join(" ")));
}