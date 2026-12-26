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

    st = redirRun("( 'echo' 'hello' ) 1>/tmp/084_test.txt", []string{});
    st = redirRun("( 'echo' 'world' ) 1>>/tmp/084_test.txt", []string{});
    st = redirRun("( while 'read' '-r' 'word'; do 'echo' \"$word\" | 'tr' 'a-z' 'A-Z'; done ) 0</tmp/084_test.txt", []string{});
    st = runCmd(exec.Command("rm", "-f", "/tmp/084_test.txt")); // line 9
    _ = st
    return;
}