macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let __sh_arg = |i: usize| std::env::args().nth(i + 1).unwrap_or_default();
    { let __sh_c = format!("{}\n", __sh_arg(0)); let _ = std::io::Write::write_all(&mut std::io::stdout(), __sh_c.as_bytes()); }
    let _ = "\n".to_string();
    print!("IFS=[\n]\n");
    std::process::ExitCode::SUCCESS
}
