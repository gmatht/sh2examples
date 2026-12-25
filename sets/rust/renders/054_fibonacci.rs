use std::cell::Cell;

fn main() -> std::process::ExitCode {
    let __SHV_i: Cell<i64> = Cell::new(0);
    let mut temp = 0i64;
    print!("=== Fibonacci Sequence (first 20 numbers) ===\n");
    let mut a = 0;
    let mut b = 1;
    print!("Fibonacci numbers:\n");
    print!("{} {} ", a, b);
    for __sh_w0 in [3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20] {
        __SHV_i.set(__sh_w0);
        temp = a + b;
        print!("{} ", temp);
        a = b;
        b = temp;
    }
    println!();
    print!("Done!\n");
    std::process::ExitCode::SUCCESS
}
