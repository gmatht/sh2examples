package main

import (
    "fmt"
)

func main() {
    var a int64
    var b int64
    var c int64

    a = 9;
    b = 4;
    c = 13; // line 6
    fmt.Print(fmt.Sprintf("a=[%v]\n", 9)); // line 7
    fmt.Print(fmt.Sprintf("b=[%v]\n", 4)); // line 8
    fmt.Print(fmt.Sprintf("c=[%v]\n", c)); // line 9
    fmt.Println(fmt.Sprintf("%v", (13 + c))); // line 10
    _ = a
    _ = b
    return;
}