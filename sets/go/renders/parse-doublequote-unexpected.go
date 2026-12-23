package main

import (
    "fmt"
)

func main() {
    var OPTIONS_SPEC any

    OPTIONS_SPEC = "--branch=<newname> ";
    fmt.Print("OPTIONS_SPEC=[--branch=<newname> ]\n");
    _ = OPTIONS_SPEC
    return;
}