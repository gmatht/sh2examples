use std::cell::Cell;

fn main() -> std::process::ExitCode {
    let __SH_RC: Cell<i32> = Cell::new(0);
    if std::fs::metadata("/dev/null").is_ok_and(|m| { use std::os::unix::fs::MetadataExt; (m.mode() & 0o140000) == 0o140000 }) {
        print!("is a socket\n");
    }
    if std::fs::metadata("/dev/null").is_ok_and(|m| { use std::os::unix::fs::MetadataExt; (m.mode() & 0o140000) == 0o140000 }) {
        print!("is a socket\n");
    } else {
    }
    { let __sh_buf = std::fs::metadata("/dev/null").is_ok_and(|m| { use std::os::unix::fs::MetadataExt; (m.mode() & 0o140000) == 0o140000 }) && {
print!("is_socket: yes\n");
(0) == 0
}; __SH_RC.set(if __sh_buf { 0 } else { 1 }); if !__sh_buf {
        print!("is_socket: no\n");
        __SH_RC.set(0);
    }
    }
    println!("done: {}", __SH_RC.get());
    std::process::ExitCode::SUCCESS
}
