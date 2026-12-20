fn main() -> std::process::ExitCode {
    println!("exit: {}", ('s:{let __sh_in=format!("{}\n", "hello world");
        let a=&["grep","-q","hello"];
        let mut c=std::process::Command::new(a[0]);
        c.args(&a[1..]);
        c.stdin(std::process::Stdio::piped());
        let Ok(mut ch)=c.spawn()else{break 's 127
        };
        {use std::io::Write as _;
        let _=ch.stdin.take().map(|mut si|si.write_all(__sh_in.as_bytes()));
        }ch.wait().map_or(1,|s|s.code().unwrap_or(1))
        }));
    std::process::ExitCode::SUCCESS
}
