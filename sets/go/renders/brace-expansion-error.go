package main

import (
    "fmt"
)

func main() {
    var st int64

    fmt.Println("1 2 3 4 5 6 7 8 9 10");
    st = 0;
    fmt.Println("a b c");
    st = 0;
    fmt.Println("file.txt file.md"); // line 5
    st = 0;
    fmt.Println(fmt.Sprintf("exit: %v", st)); // line 7
    st = 0;
    return;
}