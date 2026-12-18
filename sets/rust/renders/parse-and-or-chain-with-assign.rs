use std::cell::Cell;

fn main() -> std::process::ExitCode {
    let __SH_RC: Cell<i32> = Cell::new(0);
    let mut result = String::new();
    { let __sh_buf = { let __sh_res = 's:{let a=&["grep","-q","pattern","file.txt"];
        let mut c=std::process::Command::new(a[0]);
        c.args(&a[1..]);
        let Ok(mut ch)=c.spawn()else{break 's 127
        };
        ch.wait().map_or(1,|s|s.code().unwrap_or(1))
        }; __SH_RC.set(__sh_res); __sh_res == 0 } && { let _ = { let __sh_value = format!("{} match", result); result = format!("{} match", result); __sh_value }; __SH_RC.get() == 0 }; __SH_RC.set(if __sh_buf { 0 } else { 1 }); if !__sh_buf {
        { let __sh_value = format!("{} no-match", result); result = format!("{} no-match", result); __sh_value };
    }
    }
    println!("{}", result);
    std::process::ExitCode::SUCCESS
}
