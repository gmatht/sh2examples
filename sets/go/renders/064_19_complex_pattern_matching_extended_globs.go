package main

import (
    "fmt"
    "io"
    "os"
    "os/exec"
    "path/filepath"
    "strings"
)

func s2s(x any) string {
    if x == nil { return "" }
    return fmt.Sprintf("%v", x)
}

func runCmd(c *exec.Cmd) int64 {
    c.Stdout = os.Stdout
    c.Stderr = io.Discard
    if err := c.Run(); err != nil {
        if ee, ok := err.(*exec.ExitError); ok { return int64(ee.ExitCode()) }
        return 1
    }
    return 0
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
    var d string
    var file any
    var st int64

    d = s2s(capCmd(exec.Command("mktemp", "-d"))); // line 6
    st = runCmd(exec.Command("cd", d)); // line 7
    if st != 0 {
        st = runCmd(exec.Command("exit", "1"));
    }
    st = runCmd(exec.Command("touch", "a.txt", "b.log", "c.dat", "x.yz")); // line 8
    for _, file = range []any{"\x01SH2GLOB\x01*.txt", "\x01SH2GLOB\x01*.log", "\x01SH2GLOB\x01*.dat"} { // line 9
        switch {
            case globMatch("*.txt", s2s(file)) || globMatch("*.log", s2s(file)):
                fmt.Println(fmt.Sprintf("Text file: %v", file));
                st = 0;
            case globMatch("*.dat", s2s(file)):
                fmt.Println(fmt.Sprintf("Data file: %v", file));
                st = 0;
            case globMatch("*", s2s(file)):
                fmt.Println(fmt.Sprintf("Other file: %v", file));
                st = 0;
            default:
                _ = 0;
        }
    }
    _ = os.Chdir("/"); // line 16
    st = 0;
    st = runCmd(exec.Command("rm", "-r", "-f", d)); // line 17
    _ = st
    return;
}