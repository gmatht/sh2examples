use std::cell::RefCell;

fn main() -> std::process::ExitCode {
    let __SHV_first_half: RefCell<Vec<String>> = RefCell::new(Vec::new());
    let __SHV_last_half: RefCell<Vec<String>> = RefCell::new(Vec::new());
    let __SHV_middle: RefCell<Vec<String>> = RefCell::new(Vec::new());
    let __SHV_numbers: RefCell<Vec<i64>> = RefCell::new(Vec::new());
    *__SHV_numbers.borrow_mut() = vec![1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
    *__SHV_middle.borrow_mut() = vec![{ let __sh_value = __SHV_numbers.borrow().iter().map(|n| n.to_string()).collect::<Vec<String>>(); __sh_value[3.min(__sh_value.len())..7.min(__sh_value.len())].join(" ") }];
    *__SHV_first_half.borrow_mut() = vec![{ let __sh_value = __SHV_numbers.borrow().iter().map(|n| n.to_string()).collect::<Vec<String>>(); __sh_value[0.min(__sh_value.len())..5.min(__sh_value.len())].join(" ") }];
    *__SHV_last_half.borrow_mut() = vec![__SHV_numbers.borrow().iter().map(|n| n.to_string()).collect::<Vec<String>>().get(5..).unwrap_or(&[]).join(" ")];
    println!("Middle: {}", &*__SHV_middle.borrow().join(" "));
    println!("First half: {}", &*__SHV_first_half.borrow().join(" "));
    println!("Last half: {}", &*__SHV_last_half.borrow().join(" "));
    std::process::ExitCode::SUCCESS
}
