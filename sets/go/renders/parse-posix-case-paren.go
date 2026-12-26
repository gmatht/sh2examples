package main

import (
    "fmt"
    "os"
    "path/filepath"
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

func globMatch(pattern, s string) bool {
    ok, _ := filepath.Match(pattern, s)
    return ok
}

func main() {
    switch { // line 2
        case paramAt(1) == "start":
            fmt.Println("starting");
        case paramAt(1) == "stop":
            fmt.Println("stopping");
        case globMatch("*", paramAt(1)):
            fmt.Println("unknown");
        default:
            _ = 0;
    }
    return;
}