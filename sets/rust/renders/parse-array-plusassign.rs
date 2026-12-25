fn main() -> std::process::ExitCode {
    let __SHV_LIST: std::cell::RefCell<Vec<String>> = std::cell::RefCell::new(Vec::new());
    *__SHV_LIST.borrow_mut() = Vec::<String>::new();
    { let mut b = __SHV_LIST.borrow_mut(); for __sh_word in vec!["item1".to_string(), "item2".to_string()] { b.push(__sh_word); } };
    print!("LIST=[{}]\n", { let __sh_value = __SHV_LIST.borrow().get(0 as usize).cloned().unwrap_or_default(); if __sh_value.is_empty() { "".to_string() } else { __sh_value.to_string() } });
    std::process::ExitCode::SUCCESS
}
