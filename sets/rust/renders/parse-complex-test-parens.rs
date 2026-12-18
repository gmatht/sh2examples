use std::cell::Cell;

fn main() -> std::process::ExitCode {
    let __SH_RC: Cell<i32> = Cell::new(0);
    if (((!std::fs::symlink_metadata("/path").is_ok_and(|m| m.file_type().is_symlink())) && std::path::Path::new("/path").is_dir()) && std::path::Path::new("/path/file").is_file()) || (std::fs::symlink_metadata("/path").is_ok_and(|m| m.file_type().is_symlink()) && ('b:{let a=["readlink", "/path"];
        let mut c=std::process::Command::new(a[0]);
        c.args(&a[1..]);
        c.stdout(std::process::Stdio::piped());
        let Ok(mut ch)=c.spawn()else{break 'b String::new()
        };
        ch.wait_with_output().map(|o|String::from_utf8_lossy(&o.stdout).trim_end_matches('\n').to_string()).unwrap_or_default()
        } == "target")) && { let __sh_res = 's:{let a=&["dpkg","--compare-versions","--","1.0","le","2.0"];
        let mut c=std::process::Command::new(a[0]);
        c.args(&a[1..]);
        let Ok(mut ch)=c.spawn()else{break 's 127
        };
        ch.wait().map_or(1,|s|s.code().unwrap_or(1))
        }; __SH_RC.set(__sh_res); __sh_res == 0 } {
        print!("complex condition met\n");
    } else {
        __SH_RC.set(0);
    }
    std::process::ExitCode::from(__SH_RC.get() as u8)
}
