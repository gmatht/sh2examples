package main

import (
    "fmt"
    "io"
    "os"
    "os/exec"
    "strings"
)

func s2s(x any) string {
    if x == nil { return "" }
    return fmt.Sprintf("%v", x)
}

func capRun(script string, env []string) string {
    c := exec.Command("bash", "-c", script)
    c.Env = append(os.Environ(), env...)
    c.Stderr = io.Discard
    out, err := c.Output()
    if err != nil { return "" }
    return strings.TrimRight(string(out), "\n")
}

func main() {
    var __sh2_tc0 string

    __sh2_tc0 = s2s(capRun("'echo' 'hello'", []string{"__sh2_tc0=" + s2s(__sh2_tc0)}));
    if (s2s(__sh2_tc0) == s2s("hello")) {
        fmt.Println("match");
    }
    return;
}