macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let all_interfaces = 'b:{let a=["sed", "-n", "s/.*//p"];
        let mut c=std::process::Command::new(a[0]);
        c.args(&a[1..]);
        c.stdout(std::process::Stdio::piped());
        match std::fs::File::open("/dev/null"){Ok(f)=>{c.stdin(std::process::Stdio::from(f));
        },Err(_)=>break 'b String::new()
        }let Ok(mut ch)=c.spawn()else{break 'b String::new()
        };
        ch.wait_with_output().map(|o|String::from_utf8_lossy(&o.stdout).trim_end_matches('\n').to_string()).unwrap_or_default()
        };
    println!("{}", all_interfaces);
    std::process::ExitCode::SUCCESS
}
