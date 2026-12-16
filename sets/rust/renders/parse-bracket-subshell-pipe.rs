use std::sync::Mutex;

use std::cell::Cell;
thread_local! {
static __SH_RC: Cell<i32> = Cell::new(0);
}

static __SH_OUT: Mutex<Option<Vec<u8>>> = Mutex::new(None);

fn __sh_sink(b: &[u8]) {
    if let Some(o) = __SH_OUT.lock().unwrap().as_mut() { o.extend_from_slice(b); return; }
    let _ = std::io::Write::write_all(&mut std::io::stdout(), b);
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let __sh2_tc0_: String;
    __sh2_tc0_ = {
    let __sh_savedout = __SH_OUT.lock().unwrap().replace(Vec::new());
    let mut __sh_pbuf0: Vec<u8> = Vec::new();
    __SH_RC.set('__b:{use std::process::Stdio as S;
        let mut c0=std::process::Command::new(["service", "lightdm", "status"][0]);
        c0.args(&["service", "lightdm", "status"][1..]);
        let mut c1=std::process::Command::new(["grep", "-w", "active"][0]);
        c1.args(&["grep", "-w", "active"][1..]);
        c0.stdin(S::piped());
        match std::fs::File::create("/dev/null"){Ok(f)=>{c0.stderr(S::from(f));
        },Err(_)=>{break '__b 1;
        }}c0.stdout(S::piped());
        let Ok(mut h0)=c0.spawn()else{break '__b 127
        };
        c1.stdin(S::from(h0.stdout.take().unwrap()));
        c1.stdout(S::piped());
        let Ok(mut h1)=c1.spawn()else{let _=h0.wait();
        break '__b 127
        };
        let _=std::io::Write::write_all(&mut h0.stdin.take().unwrap(),&__sh_pbuf0);
        let o=h1.wait_with_output().ok();
        let _=h0.wait();
        if let Some(o)=&o{if !o.stdout.is_empty(){__sh_sink(&o.stdout);
        }}o.map_or(1,|o|o.status.code().unwrap_or(1))
        });
    let __sh_captured = __SH_OUT.lock().unwrap().take().unwrap();
    *__SH_OUT.lock().unwrap() = __sh_savedout;
    let mut __sh_str = String::from_utf8_lossy(&__sh_captured).to_string();
    while __sh_str.ends_with('\n') { __sh_str.pop(); }
    __sh_str
};
    { let __sh_buf = !__sh2_tc0_.clone().is_empty(); __SH_RC.set(if __sh_buf { 0 } else { 1 }); if __sh_buf {
        { let __sh_value = "yes".to_string(); let _ = "yes".to_string(); __sh_value };
        __SH_RC.set(0);
    }
    }
    std::process::ExitCode::from(__SH_RC.get() as u8)
}
