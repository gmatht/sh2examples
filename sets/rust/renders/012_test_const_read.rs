fn main() {
    let mut i = 0;
    while i < 10 {
        print!("{}", format!("{}", i.to_string()));
        i = i + 1;
    }
    print!("\n");
}