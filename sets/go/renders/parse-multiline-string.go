package main

import (
    "fmt"
)

func main() {
    var OPTIONS_SPEC any

    OPTIONS_SPEC = "--help --version ";
    fmt.Print("OPTIONS_SPEC=[--help --version ]\n");
    _ = OPTIONS_SPEC
    return;
}