use std::cell::Cell;

fn main() -> std::process::ExitCode {
    let __SH_RC: Cell<i32> = Cell::new(0);
    let __sh_arg = |i: usize| std::env::args().nth(i + 1).unwrap_or_default();
    if __sh_arg(0) == "test" {
        { let __sh_buf = {
__SH_RC.set('__b:{let mut c=std::process::Command::new(["cmd"][0]);
        c.args(&["cmd"][1..]);
        match std::fs::File::create("/dev/null"){Ok(f)=>{c.stdout(std::process::Stdio::from(f));
        },Err(_)=>break '__b 1
        }let Ok(mut ch)=c.spawn()else{break '__b 127
        };
        ch.wait().map_or(1,|s|s.code().unwrap_or(1))
        });
__SH_RC.get() == 0
}; __SH_RC.set(if __sh_buf { 0 } else { 1 }); if __sh_buf {
            print!("ok\n");
        }
        }
    } else {
        __SH_RC.set(0);
    }
    std::process::ExitCode::from(__SH_RC.get() as u8)
}
