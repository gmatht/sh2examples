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
    switch { // line 4
        case paramAt(1) == "start":
            fmt.Println("Starting...");
            switch {
                case paramAt(2) == "fast":
                    fmt.Println("Fast start");
                case paramAt(2) == "slow":
                    fmt.Println("Slow start");
                default:
                    _ = 0;
            }
        case paramAt(1) == "stop":
            fmt.Println("Stopping...");
        case paramAt(1) == "restart":
            fmt.Println("Restarting...");
            switch {
                case paramAt(2) == "soft":
                    fmt.Println("Soft restart");
                case paramAt(2) == "hard":
                    fmt.Println("Hard restart");
                default:
                    _ = 0;
            }
        default:
            _ = 0;
    }
    return;
}