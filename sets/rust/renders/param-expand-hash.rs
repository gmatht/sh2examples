macro_rules! shv { ($m:expr, $f:expr) => { $m.with($f) }; }

#[allow(non_upper_case_globals)]
fn main() -> std::process::ExitCode {
    #[allow(non_snake_case)] let MAXWAIT = "20 10";
    if MAXWAIT.rsplit_once(" ").map_or(MAXWAIT, |x| x.0).trim().parse::<i64>().unwrap_or(0) > MAXWAIT.split_once(" ").map_or(MAXWAIT, |x| x.1).trim().parse::<i64>().unwrap_or(0) {
        print!("compare done\n");
    } else {
    }
    std::process::ExitCode::SUCCESS
}
