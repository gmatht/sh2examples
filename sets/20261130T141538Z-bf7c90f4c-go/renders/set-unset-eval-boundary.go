package main

import (
    "fmt"
    "io"
    "os"
    "os/exec"
    "path/filepath"
    "regexp"
    "strconv"
    "strings"
    "unicode/utf8"
)

func s2s(x any) string {
    if x == nil { return "" }
    return fmt.Sprintf("%v", x)
}

func runeLen(s string) int64 {
    return int64(utf8.RuneCountInString(s))
}

func arrIdx(a []any, i int64) any {
    if i >= 0 && int(i) < len(a) { return a[i] }
    return nil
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

func capRun(script string, env []string) string {
    c := exec.Command("bash", "-c", script)
    c.Env = append(os.Environ(), env...)
    c.Stderr = io.Discard
    out, err := c.Output()
    if err != nil { return "" }
    return strings.TrimRight(string(out), "\n")
}

func redirRun(script string, env []string) int64 {
    c := exec.Command("bash", "-c", script)
    c.Env = append(os.Environ(), env...)
    c.Stdout = os.Stdout
    c.Stderr = io.Discard
    return runCmd(c)
}

func globRe(pat string, greedy bool) string {
    var b strings.Builder
    for i := 0; i < len(pat); i++ {
        switch pat[i] {
        case '*':
            if greedy { b.WriteString(".*") } else { b.WriteString(".*?") }
        case '?': b.WriteString(".")
        case '.', '(', ')', '+', '|', '^', '$', '[', ']', '{', '}', '\\':
            b.WriteByte('\\'); b.WriteByte(pat[i])
        default: b.WriteByte(pat[i])
        }
    }
    return b.String()
}

func pStrip(shortest bool, v, pat string) string {
    re := regexp.MustCompile("^(?:" + globRe(pat, !shortest) + ")")
    loc := re.FindStringIndex(v)
    if loc == nil { return v }
    return v[loc[1]:]
}

func pSuf(shortest bool, v, pat string) string {
    var re *regexp.Regexp
    if shortest {
        re = regexp.MustCompile("^(.*)" + globRe(pat, true) + ".*?$")
    } else {
        re = regexp.MustCompile("^(.*?)" + globRe(pat, true) + ".*$")
    }
    m := re.FindStringSubmatchIndex(v)
    if m == nil { return v }
    return v[:m[3]]
}

func pRep(v, pat, rep string, all bool) string {
    re := regexp.MustCompile(globRe(pat, true))
    if all { return re.ReplaceAllString(v, rep) }
    l := re.FindStringIndex(v)
    if l == nil { return v }
    return v[:l[0]] + rep + v[l[1]:]
}

var vars = map[string]any{}

func pValRaw(name string) any {
    if v, ok := vars[name]; ok { return v }
    return os.Getenv(name)
}

func pVal(name string) string {
    if strings.HasPrefix(name, "#") {
        n := name[1:]
        if strings.HasSuffix(n, "[@]") {
            a, _ := pValRaw(n[:len(n)-3]).([]any)
            return strconv.FormatInt(int64(len(a)), 10)
        }
        if a, ok := pValRaw(n).([]any); ok {
            return strconv.FormatInt(int64(len(a)), 10)
        }
        return strconv.FormatInt(runeLen(s2s(pValRaw(n))), 10)
    }
    if strings.HasSuffix(name, "[@]") {
        a, _ := pValRaw(name[:len(name)-3]).([]any)
        out := make([]string, 0, len(a))
        for _, v := range a { out = append(out, s2s(v)) }
        return strings.Join(out, " ")
    }
    if i := strings.Index(name, "["); i > 0 && strings.HasSuffix(name, "]") {
        a, _ := pValRaw(name[:i]).([]any)
        k, err := strconv.ParseInt(name[i+1:len(name)-1], 0, 64)
        if err != nil {
            m, _ := pValRaw(name[:i]).(map[string]any)
            return s2s(m[name[i+1:len(name)-1]])
        }
        return s2s(arrIdx(a, k))
    }
    return s2s(pValRaw(name))
}

func pExp(op, name string, args ...string) string {
    v := pVal(name)
    switch op {
    case "":
        return v
    case "^":
        if v == "" { return v }
        return strings.ToUpper(v[:1]) + v[1:]
    case "^^":
        return strings.ToUpper(v)
    case ",":
        if v == "" { return v }
        return strings.ToLower(v[:1]) + v[1:]
    case ",,":
        return strings.ToLower(v)
    case "#":
        if len(args) > 0 { return pStrip(true, v, args[0]) }
        return v
    case "##":
        if len(args) > 0 { return pStrip(false, v, args[0]) }
        return v
    case "%":
        if len(args) > 0 { return pSuf(true, v, args[0]) }
        return v
    case "%%":
        if len(args) > 0 { return pSuf(false, v, args[0]) }
        return v
    case "/":
        if len(args) >= 2 { return pRep(v, args[0], args[1], false) }
        if len(args) >= 1 { return pRep(v, args[0], "", false) }
        return v
    case "//":
        if len(args) >= 2 { return pRep(v, args[0], args[1], true) }
        if len(args) >= 1 { return pRep(v, args[0], "", true) }
        return v
    case "len":
        return strconv.FormatInt(runeLen(v), 10)
    case "basename":
        return filepath.Base(v)
    case "dirname":
        return filepath.Dir(v)
    case "slice":
        st := int64(0)
        if len(args) > 0 { st, _ = strconv.ParseInt(args[0], 0, 64) }
        if st < 0 { st = int64(runeLen(v)) + st }
        if st > int64(runeLen(v)) { st = int64(runeLen(v)) }
        if st < 0 { st = 0 }
        rs := []rune(v)
        if len(args) < 2 { return string(rs[st:]) }
        ln, _ := strconv.ParseInt(args[1], 0, 64)
        en := st + ln
        if en < 0 { en = int64(len(rs)) + en }
        if en > int64(len(rs)) { en = int64(len(rs)) }
        if en < st { en = st }
        return string(rs[st:en])
    case ":-", "-":
        if v == "" && len(args) > 0 { return expand(args[0]) }
        return v
    case ":=":
        if v == "" && len(args) > 0 {
            d := expand(args[0])
            vars[name] = d
            return d
        }
        return v
    case ":?":
        if v == "" {
            if len(args) > 0 { _ = expand(args[0]) }
            os.Exit(1)
        }
        return v
    case "+":
        if v == "" { return "" }
        if len(args) > 0 { return expand(args[0]) }
        return v
    }
    return v
}

func expand(s string) string {
    var out strings.Builder
    for i := 0; i < len(s); {
        if s[i] == '$' && i+1 < len(s) {
            if s[i+1] == '(' {
                d := 1
                j := i + 2
                for j < len(s) && d > 0 {
                    if s[j] == '(' { d++ }
                    if s[j] == ')' { d-- }
                    j++
                }
                out.WriteString(capRun(s[i+2:j-1], nil))
                i = j
                continue
            }
            if s[i+1] == '{' {
                j := i + 2
                for j < len(s) && s[j] != '}' { j++ }
                if j >= len(s) { out.WriteString(s[i:]); break }
                out.WriteString(pExpStr(s[i+2 : j]))
                i = j + 1
                continue
            }
            j := i + 1
            for j < len(s) && (s[j] >= 'a' && s[j] <= 'z' || s[j] >= 'A' && s[j] <= 'Z' || s[j] >= '0' && s[j] <= '9' || s[j] == '_') { j++ }
            out.WriteString(pVal(s[i+1 : j]))
            i = j
            continue
        }
        out.WriteByte(s[i])
        i++
    }
    return out.String()
}

func pExpStr(inner string) string {
    for _, op := range []string{":-", ":=", ":?", "##", "%%", "//", "^^", ",,", "#", "%", "/", "^", ","} {
        if idx := strings.Index(inner, op); idx > 0 {
            return pExp(op, inner[:idx], inner[idx+len(op):])
        }
    }
    if strings.HasPrefix(inner, "#") { return pVal(inner) }
    return pVal(inner)
}

func main() {
    var emp any
    var s any
    var un any
    var x string
    var st int64

    s = "set"; vars["s"] = s; // line 39
    emp = ""; vars["emp"] = emp; // line 40
    un = "temp"; vars["un"] = un; // line 41
    un = nil; // line 42
    st = runCmd(exec.Command("eval", "test", "${un+set}")); // line 44
    if st == 0 {
        st = runCmd(exec.Command("echo", "un-plus"));
    }
    if st != 0 {
        st = runCmd(exec.Command("echo", "un-no"));
    }
    st = runCmd(exec.Command("eval", "test", "${emp+set}")); // line 45
    if st == 0 {
        st = runCmd(exec.Command("echo", "emp-plus"));
    }
    if st != 0 {
        st = runCmd(exec.Command("echo", "emp-no"));
    }
    st = runCmd(exec.Command("eval", "test", "${s+set}")); // line 46
    if st == 0 {
        st = runCmd(exec.Command("echo", "s-plus"));
    }
    if st != 0 {
        st = runCmd(exec.Command("echo", "s-no"));
    }
    st = runCmd(exec.Command("eval", "test", "${never+set}")); // line 47
    if st == 0 {
        st = runCmd(exec.Command("echo", "never-plus"));
    }
    if st != 0 {
        st = runCmd(exec.Command("echo", "never-no"));
    }
    st = redirRun("echo \"eval: [${un+}] [${emp+}] [${s+}] [${never+}]\"", []string{"emp=" + s2s(emp), "s=" + s2s(s), "un=" + s2s(un), "x=" + s2s(x)}); // line 49
    st = redirRun("echo \"eval-dash: [${un-D}] [${emp-D}] [${s-D}] [${never-D}]\"", []string{"emp=" + s2s(emp), "s=" + s2s(s), "un=" + s2s(un), "x=" + s2s(x)}); // line 50
    st = redirRun("echo \"eval-colon: [${un:-C}] [${emp:-C}] [${s:-C}] [${never:-C}]\"", []string{"emp=" + s2s(emp), "s=" + s2s(s), "un=" + s2s(un), "x=" + s2s(x)}); // line 51
    x = s2s(capRun("'printf' '%s|' \"${un+set}\" \"${emp+set}\" \"${s+set}\" \"${never+set}\"", []string{"emp=" + s2s(emp), "s=" + s2s(s), "un=" + s2s(un), "x=" + s2s(x)})); vars["x"] = x; // line 56
    st = 0;
    fmt.Println(fmt.Sprintf("cmdsub=%v", x)); // line 57
    st = 0;
    st = redirRun("echo -n pipe:[${un+set}][${emp+set}][${s+set}][${never+set}]\n | 'cat'", []string{"emp=" + s2s(emp), "s=" + s2s(s), "un=" + s2s(un), "x=" + s2s(x)});
    fmt.Println(fmt.Sprintf("sub:[%v][%v][%v][%v]", pExp("+", "un", "set"), pExp("+", "emp", "set"), pExp("+", "s", "set"), pExp("+", "never", "set"))); // line 59
    st = 0;
    st = redirRun("ueq=${un=U}; echo \"eval-eq=[$ueq] un=[$un]\"", []string{"emp=" + s2s(emp), "s=" + s2s(s), "un=" + s2s(un), "x=" + s2s(x)}); // line 63
    st = redirRun("ecol=${emp:=E}; echo \"eval-ceq=[$ecol] emp=[$emp]\"", []string{"emp=" + s2s(emp), "s=" + s2s(s), "un=" + s2s(un), "x=" + s2s(x)}); // line 64
    fmt.Println(fmt.Sprintf("final: [%v] [%v] [%v] [%v]", pExp("+", "un", ""), pExp("+", "emp", ""), pExp("+", "s", ""), pExp("+", "never", ""))); // line 65
    st = 0;
    _ = emp
    _ = s
    _ = un
    _ = st
    return;
}