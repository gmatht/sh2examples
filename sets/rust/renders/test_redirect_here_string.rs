fn main() -> std::process::ExitCode {
    let _ = '__b:{let mut c=std::process::Command::new(["tr", "a-z", "A-Z"][0]);
        c.args(&["tr", "a-z", "A-Z"][1..]);
        match std::fs::File::create("/dev/null"){Ok(f)=>{c.stdout(std::process::Stdio::from(f));
        },Err(_)=>break '__b 1
        }c.stdin(std::process::Stdio::piped());
        let Ok(mut ch)=c.spawn()else{break '__b 127
        };
        if let Some(d)=Some(format!("{}\n", "hello").as_bytes()){let _=std::io::Write::write_all(&mut ch.stdin.take().unwrap(),d);
        }ch.wait().map_or(1,|s|s.code().unwrap_or(1))
        };
    print!("done\n");
    std::process::ExitCode::SUCCESS
}
