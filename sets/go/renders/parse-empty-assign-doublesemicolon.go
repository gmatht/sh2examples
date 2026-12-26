package main

import (
    "fmt"
    "os"
    "path/filepath"
)

func globMatch(pattern, s string) bool {
    ok, _ := filepath.Match(pattern, s)
    return ok
}

func main() {
    switch {
        case os.Getenv("needop") == "":
            fmt.Println("empty");
        case globMatch("*", os.Getenv("needop")):
        default:
            _ = 0;
    }
    return;
}