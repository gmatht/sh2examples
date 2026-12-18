package main

import (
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

    st = redirRun("( 'echo' 'a' ) 1>/tmp/while_test.txt", []string{}); // line 3
    st = redirRun("( 'echo' 'b' ) 1>>/tmp/while_test.txt", []string{}); // line 4
    st = redirRun("( while 'read' '-r' 'line'; do 'echo' \"Line: $line\"; done ) 0</tmp/while_test.txt", []string{}); // line 5
    st = runCmd(exec.Command("rm", "-f", "/tmp/while_test.txt")); // line 8
    _ = st
    return;
}