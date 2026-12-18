fn main() -> std::process::ExitCode {
    let _ = ((!{ let __sh_res = 's:{let a=&["grep","-q","foo","/dev/null"];
        let mut c=std::process::Command::new(a[0]);
        c.args(&a[1..]);
        let Ok(mut ch)=c.spawn()else{break 's 127
        };
        ch.wait().map_or(1,|s|s.code().unwrap_or(1))
        };  __sh_res == 0 }) as i64).to_string();
    println!("exit: {}", (0));
    std::process::ExitCode::SUCCESS
}
