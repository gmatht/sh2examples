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

func b2i(b bool) int64 {
    if b { return 1 }
    return 0
}

func runeLen(s string) int64 {
    return int64(utf8.RuneCountInString(s))
}

func arrIdx(a []any, i int64) any {
    if i >= 0 && int(i) < len(a) { return a[i] }
    return nil
}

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
    var e any
    var p string
    var q string
    var re string
    var re2 string
    var ru string
    var ru2 string
    var rv string
    var rv2 string
    var v any
    var st int64

    v = "set"; vars["v"] = v; // line 56
    e = ""; vars["e"] = e; // line 57
    fmt.Println(fmt.Sprintf("v: plus=[%v] alt=[%v] minus=[%v] def=[%v] colplus=[%v] colminus=[%v]", pExp("+", "v", ""), pExp("+", "v", "ALT"), pExp("", "v"), pExp("-", "v", "DEF"), pExp(":+", "v", "T"), pExp(":-", "v", "TD")));
    fmt.Println(fmt.Sprintf("e: plus=[%v] alt=[%v] minus=[%v] def=[%v] colplus=[%v] colminus=[%v]", pExp("+", "e", ""), pExp("+", "e", "ALT"), pExp("", "e"), pExp("-", "e", "DEF"), pExp(":+", "e", "T"), pExp(":-", "e", "TD")));
    fmt.Println(fmt.Sprintf("u: plus=[%v] alt=[%v] minus=[%v] def=[%v] colplus=[%v] colminus=[%v]", pExp("+", "u", ""), pExp("+", "u", "ALT"), pExp("", "u"), pExp("-", "u", "DEF"), pExp(":+", "u", "T"), pExp(":-", "u", "TD")));
    st = runCmd(exec.Command("test", s2s(strings.Join(strings.Fields(s2s(pExp("+", "v", ""))), " ")))); // line 65
    if st == 0 {
        st = runCmd(exec.Command("echo", "vplus-true"));
    }
    if st != 0 {
        st = runCmd(exec.Command("echo", "vplus-false"));
    }
    st = runCmd(exec.Command("test", s2s(strings.Join(strings.Fields(s2s(pExp("+", "e", ""))), " ")))); // line 66
    if st == 0 {
        st = runCmd(exec.Command("echo", "eplus-true"));
    }
    if st != 0 {
        st = runCmd(exec.Command("echo", "eplus-false"));
    }
    st = runCmd(exec.Command("test", s2s(strings.Join(strings.Fields(s2s(pExp("+", "u", ""))), " ")))); // line 67
    if st == 0 {
        st = runCmd(exec.Command("echo", "uplus-true"));
    }
    if st != 0 {
        st = runCmd(exec.Command("echo", "uplus-false"));
    }
    st = runCmd(exec.Command("test", s2s(strings.Join(strings.Fields(s2s(pExp("+", "v", "ALT"))), " ")))); // line 68
    if st == 0 {
        st = runCmd(exec.Command("echo", "valt-true"));
    }
    if st != 0 {
        st = runCmd(exec.Command("echo", "valt-false"));
    }
    st = runCmd(exec.Command("test", s2s(strings.Join(strings.Fields(s2s(pExp("+", "e", "ALT"))), " ")))); // line 69
    if st == 0 {
        st = runCmd(exec.Command("echo", "ealt-true"));
    }
    if st != 0 {
        st = runCmd(exec.Command("echo", "ealt-false"));
    }
    st = runCmd(exec.Command("test", s2s(strings.Join(strings.Fields(s2s(pExp("+", "u", "ALT"))), " ")))); // line 70
    if st == 0 {
        st = runCmd(exec.Command("echo", "ualt-true"));
    }
    if st != 0 {
        st = runCmd(exec.Command("echo", "ualt-false"));
    }
    st = b2i(!((s2s(os.Getenv("v-DEF")) == s2s("set")))); // line 73
    if st == 0 {
        st = runCmd(exec.Command("echo", "v-minus-value"));
    }
    st = b2i(!((s2s(os.Getenv("e-DEF")) == s2s("")))); // line 74
    if st == 0 {
        st = runCmd(exec.Command("echo", "e-minus-empty"));
    }
    st = b2i(!((s2s(os.Getenv("u-DEF")) == s2s("DEF")))); // line 75
    if st == 0 {
        st = runCmd(exec.Command("echo", "u-minus-default"));
    }
    st = b2i(!((s2s(os.Getenv("v:-TD")) == s2s("set")))); // line 76
    if st == 0 {
        st = runCmd(exec.Command("echo", "v-colonminus-value"));
    }
    st = b2i(!((s2s(os.Getenv("e:-TD")) == s2s("TD")))); // line 77
    if st == 0 {
        st = runCmd(exec.Command("echo", "e-colonminus-default"));
    }
    st = b2i(!((s2s(os.Getenv("u:-TD")) == s2s("TD")))); // line 78
    if st == 0 {
        st = runCmd(exec.Command("echo", "u-colonminus-default"));
    }
    rv = s2s(pExp("=", "v", "VD")); vars["rv"] = rv; // line 82
    st = 0;
    fmt.Println(fmt.Sprintf("v-eq=[%v] v=[%v]", rv, v)); // line 82
    st = 0;
    re = s2s(pExp("=", "e", "ED")); vars["re"] = re; // line 83
    st = 0;
    fmt.Println(fmt.Sprintf("e-eq=[%v] e=[%v]", re, e)); // line 83
    st = 0;
    ru = s2s(pExp("=", "u", "UD")); vars["ru"] = ru; // line 84
    st = 0;
    fmt.Println(fmt.Sprintf("u-eq=[%v] u=[%v]", ru, os.Getenv("u"))); // line 84
    st = 0;
    rv2 = s2s(pExp(":=", "v", "VT")); vars["rv2"] = rv2; // line 85
    st = 0;
    fmt.Println(fmt.Sprintf("v-ceq=[%v] v=[%v]", rv2, v)); // line 85
    st = 0;
    re2 = s2s(pExp(":=", "e", "ET")); vars["re2"] = re2; // line 86
    st = 0;
    fmt.Println(fmt.Sprintf("e-ceq=[%v] e=[%v]", re2, e)); // line 86
    st = 0;
    ru2 = s2s(pExp(":=", "u", "UT")); vars["ru2"] = ru2; // line 87
    st = 0;
    fmt.Println(fmt.Sprintf("u-ceq=[%v] u=[%v]", ru2, os.Getenv("u"))); // line 87
    st = 0;
    p = paramAt(1); vars["p"] = p; // line 91
    st = 0;
    fmt.Println(fmt.Sprintf("p(absent): plus=[%v] alt=[%v] minus=[%v] def=[%v]", pExp("+", "p", ""), pExp("+", "p", "ALT"), pExp("", "p"), pExp("-", "p", "DEF")));
    st = 0;
    st = runCmd(exec.Command("test", s2s(strings.Join(strings.Fields(s2s(pExp("+", "p", "set"))), " ")))); // line 93
    if st == 0 {
        st = runCmd(exec.Command("echo", "p-plus-set"));
    }
    if st != 0 {
        st = runCmd(exec.Command("echo", "p-plus-unset"));
    }
    q = paramAt(1); vars["q"] = q; // line 98
    st = 0;
    fmt.Println(fmt.Sprintf("q(present): plus=[%v] alt=[%v] minus=[%v] def=[%v]", pExp("+", "q", ""), pExp("+", "q", "ALT"), pExp("", "q"), pExp("-", "q", "DEF")));
    st = 0;
    st = runCmd(exec.Command("test", s2s(strings.Join(strings.Fields(s2s(pExp("+", "q", "set"))), " ")))); // line 100
    if st == 0 {
        st = runCmd(exec.Command("echo", "q-plus-set"));
    }
    if st != 0 {
        st = runCmd(exec.Command("echo", "q-plus-unset"));
    }
    st = runCmd(exec.Command("eval", "test", "${v+set}")); // line 104
    if st == 0 {
        st = runCmd(exec.Command("echo", "eval-plus-set"));
    }
    if st != 0 {
        st = runCmd(exec.Command("echo", "eval-plus-unset"));
    }
    fmt.Println(fmt.Sprintf("final v=[%v] e=[%v] u=[%v]", v, e, os.Getenv("u"))); // line 106
    st = 0;
    _ = p
    _ = q
    _ = st
    return;
}