macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    let __sh2_tc0_: String;
    __sh2_tc0_ = "hello".to_string();
    if __sh2_tc0_.clone() == "hello" {
        print!("match\n");
    } else {
    }
    std::process::ExitCode::SUCCESS
}
