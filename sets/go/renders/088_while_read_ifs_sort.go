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

    st = redirRun("( 'echo' 'b:2' ) 1>/tmp/088_data.txt", []string{});
    st = redirRun("( 'echo' 'a:1' ) 1>>/tmp/088_data.txt", []string{});
    st = redirRun("( 'echo' 'c:3' ) 1>>/tmp/088_data.txt", []string{});
    st = redirRun("( 'read' '-r' 'name' 'num' ) 0</tmp/088_data.txt | 'sort' '-n'", []string{}); // line 7
    st = runCmd(exec.Command("rm", "-f", "/tmp/088_data.txt")); // line 10
    _ = st
    return;
}