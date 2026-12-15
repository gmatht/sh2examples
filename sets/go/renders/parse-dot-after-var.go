package main

import (
    "fmt"
)

func main() {
    var DEST any

    DEST = "/path/to/file";
    // TODO(unsupported): redirect
    if (!(0 == 0)) {
        fmt.Println("failed");
    }
    fmt.Print("DEST=[/path/to/file]\n");
    _ = DEST
    return;
}
// 1 construct(s) lowered to TODO markers