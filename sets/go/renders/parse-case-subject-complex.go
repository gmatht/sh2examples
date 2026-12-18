package main

import (
    "fmt"
    "io"
    "os"
    "os/exec"
    "path/filepath"
    "strings"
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

func capCmd(c *exec.Cmd) string {
    c.Stderr = io.Discard
    out, err := c.Output()
    if err != nil { return "" }
    return strings.TrimRight(string(out), "\n")
}

func globMatch(pattern, s string) bool {
    ok, _ := filepath.Match(pattern, s)
    return ok
}

func main() {
    switch { // line 3
        case fmt.Sprintf("%v-%v", paramAt(1), capCmd(exec.Command("uname", "-s"))) == "regex-Linux":
            fmt.Println("Linux");
        case globMatch("regex-*", fmt.Sprintf("%v-%v", paramAt(1), capCmd(exec.Command("uname", "-s")))):
            fmt.Println(fmt.Sprintf("Other: %v", capCmd(exec.Command("uname", "-s"))));
        default:
            _ = 0;
    }
    return;
}