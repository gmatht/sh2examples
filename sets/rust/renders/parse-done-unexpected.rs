fn main() -> std::process::ExitCode {
    let mut __sh_while_ran0 = false;
    let mut __sh_while_last1 = 0;
    loop {
        __sh_while_ran0 = true;
        print!("loop\n");
        __sh_while_last1 = (0);
        break;
    }
    if !__sh_while_ran0 {  } else {  }
    println!("status: {}", "ok");
    std::process::ExitCode::SUCCESS
}
