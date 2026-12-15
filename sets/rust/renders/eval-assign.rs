use std::cell::{Cell, RefCell};

fn main() -> std::process::ExitCode {
    let __SHV_x: Cell<i64> = Cell::new(0);
    let __SHV_y: RefCell<String> = RefCell::new(String::new());
    __SHV_x.set(5);
    *__SHV_y.borrow_mut() = format!("{}+1", __SHV_x.get().to_string());
    println!("y={}", &*__SHV_y.borrow());
    std::process::ExitCode::SUCCESS
}
