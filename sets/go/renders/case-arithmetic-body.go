package main

import (
    "fmt"
    "path/filepath"
)

func s2s(x any) string {
    if x == nil { return "" }
    return fmt.Sprintf("%v", x)
}

func globMatch(pattern, s string) bool {
    ok, _ := filepath.Match(pattern, s)
    return ok
}

func main() {
    var st int64

    switch { // line 3
        case s2s(st) == "0":
            fmt.Println(fmt.Sprintf("%v", (1 + 2)));
            st = 0;
        case globMatch("*", s2s(st)):
            fmt.Println("other");
            st = 0;
        default:
            _ = 0;
    }
    return;
}