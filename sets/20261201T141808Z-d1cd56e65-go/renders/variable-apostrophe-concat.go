package main

import (
    "fmt"
    "strings"
)

func main() {
    var x any
    var y string

    x = "hello"; // line 3
    y = fmt.Sprintf("%vworld", "hello");
    fmt.Println(fmt.Sprintf("%v", strings.Join(strings.Fields(y), " "))); // line 5
    fmt.Print("x=[hello]\n");
    _ = x
    return;
}