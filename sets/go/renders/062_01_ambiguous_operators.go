package main

import (
    "fmt"
)

func main() {
    var result int64

    fmt.Println("Testing ambiguous operators...");
    result = 512;
    fmt.Println(fmt.Sprintf("2**3**2 = %v", result)); // line 7
    return;
}