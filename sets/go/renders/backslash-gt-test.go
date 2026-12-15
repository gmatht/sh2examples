package main

import (
    "fmt"
)

func s2s(x any) string {
    if x == nil { return "" }
    return fmt.Sprintf("%v", x)
}

func main() {
    var a int64
    var b int64

    a = 5; // line 3
    b = 10; // line 4
    if (s2s(5) > s2s(10)) {
        fmt.Println("a > b");
    }
    fmt.Print("a=[5]\n");
    fmt.Print("b=[10]\n");
    _ = a
    _ = b
    return;
}