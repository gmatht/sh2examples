package main

import (
    "fmt"
    "path/filepath"
)

func globMatch(pattern, s string) bool {
    ok, _ := filepath.Match(pattern, s)
    return ok
}

func main() {
    switch {
        case globMatch("*llo", "hello"):
            fmt.Println("case=match");
        case globMatch("*", "hello"):
            fmt.Println("case=no");
        default:
            _ = 0;
    }
    switch {
        case globMatch("*llo", "abc"):
            fmt.Println("case2=match");
        case globMatch("*", "abc"):
            fmt.Println("case2=no");
        default:
            _ = 0;
    }
    return;
}