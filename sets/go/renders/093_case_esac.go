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
        case "hello" == "hello":
            fmt.Println("Hi!");
        case "hello" == "bye":
            fmt.Println("Bye!");
        case globMatch("*", "hello"):
            fmt.Println("Other");
        default:
            _ = 0;
    }
    return;
}