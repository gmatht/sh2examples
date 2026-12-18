package main

import (
    "fmt"
    "io"
    "os"
    "os/exec"
)

func runCmd(c *exec.Cmd) int64 {
    c.Stdout = os.Stdout
    c.Stderr = io.Discard
    if err := c.Run(); err != nil {
        if ee, ok := err.(*exec.ExitError); ok { return int64(ee.ExitCode()) }
        return 1
    }
    return 0
}

func redirRun(script string, env []string) int64 {
    c := exec.Command("bash", "-c", script)
    c.Env = append(os.Environ(), env...)
    c.Stdout = os.Stdout
    c.Stderr = io.Discard
    return runCmd(c)
}

func main() {
    var st int64

    st = redirRun("( 'echo' 'a' ) 1>/tmp/paste_a.txt", []string{}); // line 3
    st = redirRun("( 'echo' 'b' ) 1>/tmp/paste_b.txt", []string{}); // line 4
    st = runCmd(exec.Command("paste", "/tmp/paste_a.txt", "/tmp/paste_b.txt")); // line 5
    st = runCmd(exec.Command("rm", "-f", "/tmp/paste_a.txt", "/tmp/paste_b.txt")); // line 6
    fmt.Println(fmt.Sprintf("exit: %v", st)); // line 8
    st = 0;
    return;
}