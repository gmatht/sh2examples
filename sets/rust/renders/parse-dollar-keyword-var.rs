macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let exec = "/usr/sbin/dkms".to_string();
    let prog = { let __sh_str: String = exec.clone().to_string(); let __sh_delim: &str = "/"; match __sh_str.rfind(__sh_delim) { Some(__sh_begin) => __sh_str[__sh_begin + __sh_delim.len()..].to_string(), None => __sh_str } };
    { let __sh_buf = std::path::Path::new("/usr/sbin/dkms").is_file();  if !__sh_buf {
        {}
        std::process::exit(0);
    }
    }
    print!("prog=[{}]\n", prog);
    std::process::ExitCode::SUCCESS
}
