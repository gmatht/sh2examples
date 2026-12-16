
use std::cell::Cell;

thread_local! { #[allow(non_upper_case_globals)] static __SHV_file: std::cell::RefCell<String> = const { std::cell::RefCell::new(String::new()) }; }

fn __sh_split_words(s: &str) -> Vec<String> {
    s.split(|c: char| c == ' ' || c == '\t' || c == '\n').filter(|w| !w.is_empty()).map(str::to_string).collect()
}

macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    get_file_size("test_simple_function.sh".to_string());
    std::process::ExitCode::from(0 as u8)
}

#[allow(dead_code)]
fn get_file_size(p0: String) {
    let __sh_loc_file: std::cell::RefCell<Option<String>> = std::cell::RefCell::new(None);
    shv!(__SHV_file, |v| *v.borrow_mut() = format!("{}", p0.clone()));
    
    let size = __sh_split_words(&'b:{let mut c=std::process::Command::new(["wc", "-c"][0]);
        c.args(&["wc", "-c"][1..]);
        c.stdout(std::process::Stdio::piped());
        match std::fs::File::open(&shv!(__SHV_file, |v| v.borrow().clone())){Ok(f)=>{c.stdin(std::process::Stdio::from(f));
        },Err(_)=>break 'b String::new()
        }let Ok(mut ch)=c.spawn()else{break 'b String::new()
        };
        ch.wait_with_output().map(|o|String::from_utf8_lossy(&o.stdout).trim_end_matches('\n').to_string()).unwrap_or_default()
        }).join(" ");
    println!("File {} has {} bytes", shv!(__SHV_file, |v| v.borrow().clone()), size);
    
    if let Some(__sh_loc) = __sh_loc_file.take() { shv!(__SHV_file, |v| *v.borrow_mut() = __sh_loc); }
}
