package main

import (
    "fmt"
    "os"
)

var fArgs []string

func argsList() []string {
    if len(fArgs) > 0 { return fArgs }
    if len(os.Args) > 1 { return os.Args[1:] }
    return nil
}

func paramAt(i int) string {
    a := argsList()
    if i >= 1 && i <= len(a) { return a[i-1] }
    return ""
}

func main() {
    switch { // line 2
        case paramAt(1) == "on":
            fmt.Println(fmt.Sprintf("Please rerun \\`%v on'", paramAt(0)));
        default:
            _ = 0;
    }
    return;
}