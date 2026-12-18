fn __sh_dirname_args(argv: &[String]) -> Option<String> {
    if argv.is_empty() {
        eprintln!("dirname: missing operand\nTry 'dirname --help' for more information.");
        return None;
    }
    let mut out: Vec<String> = Vec::new();
    for p in argv {
        if p.is_empty() {
            out.push(".".to_string());
            continue;
        }
        let t = p.trim_end_matches('/');
        if t.is_empty() {
            out.push("/".to_string());
            continue;
        }
        out.push(match t.rfind('/') {
            None => ".".to_string(),
            Some(i) => {
                let d = t[..i].trim_end_matches('/');
                if d.is_empty() { "/".to_string() } else { d.to_string() }
            }
        });
    }
    Some(out.join("\n"))
}

fn main() -> std::process::ExitCode {
    { let __sh_buf = { let __sh_res = std::env::set_current_dir(format!("{}/../..", match __sh_dirname_args(&vec![std::env::args().next().unwrap_or_default()]) { Some(__sh_ch) => {  __sh_ch } None => {  String::new() } })); __sh_res.is_ok() };  if !__sh_buf {
        let _ = 's:{let a=&["die","Could not cd"];
        let mut c=std::process::Command::new(a[0]);
        c.args(&a[1..]);
        let Ok(mut ch)=c.spawn()else{break 's 127
        };
        ch.wait().map_or(1,|s|s.code().unwrap_or(1))
        };
    }
    }
    print!("parsed OK\n");
    std::process::ExitCode::SUCCESS
}
