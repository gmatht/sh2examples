import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;

public class Sh2Program {
    static long __SH_RC = 0;
    static String __SH_T = "";
    static String __v___mf = "";
    static boolean __SH_NOCASE = false;
    static String __SH_CWD = System.getProperty("user.dir");
    static LinkedHashMap<String, String> __SH_EXPORTS = new LinkedHashMap<>();
    static LinkedHashMap<String, String> __SH_ENV = new LinkedHashMap<>();
    static LinkedHashMap<String, String> __SH_SYNC = new LinkedHashMap<>();
    static List<Thread> __SH_BG = java.util.Collections.synchronizedList(new ArrayList<>());
    static List<String> __SH_ARGV = new ArrayList<>();
    static Scanner __SH_IN = new Scanner(System.in);
    static String __v_a = "";
    static String __v_b = "";
    static String __v_c = "";
    static String __v_data_type = "";
    static String __v_dir_count = "";
    static String __v_file_count = "";
    static String __v_file_info = "";
    static String __v_host = "";
    static String __v_i = "";
    static String __v_j = "";
    static String __v_letter = "";
    static String __v_letters = "";
    static String __v_num = "";
    static String __v_numbers = "";
    static String __v_port = "";
    static String __v_result = "";
    static String __v_user = "";
    static String __v_value = "";
    static List<String> __a_letters = new ArrayList<>();
    static List<String> __a_matrix = new ArrayList<>();
    static List<String> __a_numbers = new ArrayList<>();
    static List<String> __k_matrix = new ArrayList<>();
    static PrintStream __fd3 = null;
    static PrintStream __fd4 = null;
    static PrintStream __fd5 = null;
    static PrintStream __fd6 = null;
    static PrintStream __fd7 = null;
    static PrintStream __fd8 = null;
    static PrintStream __fd9 = null;


    static String shSnapshot() {
        StringBuilder b = new StringBuilder();
        b.append('\u0001').append(__v_a);
        b.append('\u0001').append(__v_b);
        b.append('\u0001').append(__v_c);
        b.append('\u0001').append(__v_data_type);
        b.append('\u0001').append(__v_dir_count);
        b.append('\u0001').append(__v_file_count);
        b.append('\u0001').append(__v_file_info);
        b.append('\u0001').append(__v_host);
        b.append('\u0001').append(__v_i);
        b.append('\u0001').append(__v_j);
        b.append('\u0001').append(__v_letter);
        b.append('\u0001').append(__v_letters);
        b.append('\u0001').append(__v_num);
        b.append('\u0001').append(__v_numbers);
        b.append('\u0001').append(__v_port);
        b.append('\u0001').append(__v_result);
        b.append('\u0001').append(__v_user);
        b.append('\u0001').append(__v_value);
        b.append('\u0001').append(String.join("\u0002", __a_letters));
        b.append('\u0001').append(String.join("\u0002", __a_matrix));
        b.append('\u0001').append(String.join("\u0002", __a_numbers));
        return b.toString();
    }
    static void shRestore(String s) {
        String[] p = s.split("\u0001", -1);
        int i = 1;
        if (i < p.length) __v_a = p[i++];
        if (i < p.length) __v_b = p[i++];
        if (i < p.length) __v_c = p[i++];
        if (i < p.length) __v_data_type = p[i++];
        if (i < p.length) __v_dir_count = p[i++];
        if (i < p.length) __v_file_count = p[i++];
        if (i < p.length) __v_file_info = p[i++];
        if (i < p.length) __v_host = p[i++];
        if (i < p.length) __v_i = p[i++];
        if (i < p.length) __v_j = p[i++];
        if (i < p.length) __v_letter = p[i++];
        if (i < p.length) __v_letters = p[i++];
        if (i < p.length) __v_num = p[i++];
        if (i < p.length) __v_numbers = p[i++];
        if (i < p.length) __v_port = p[i++];
        if (i < p.length) __v_result = p[i++];
        if (i < p.length) __v_user = p[i++];
        if (i < p.length) __v_value = p[i++];
        if (i < p.length) { __a_letters = new ArrayList<>(); if (!p[i].isEmpty()) __a_letters.addAll(Arrays.asList(p[i++].split("\u0002", -1))); else i++; }
        if (i < p.length) { __a_matrix = new ArrayList<>(); if (!p[i].isEmpty()) __a_matrix.addAll(Arrays.asList(p[i++].split("\u0002", -1))); else i++; }
        if (i < p.length) { __a_numbers = new ArrayList<>(); if (!p[i].isEmpty()) __a_numbers.addAll(Arrays.asList(p[i++].split("\u0002", -1))); else i++; }
    }

    public static void main(String[] args) throws Exception {
    System.setProperty("SH2_SYNC_FILE", shSyncFile().getAbsolutePath());
    shRun("_sh_syncvar() { printf '%s %s\\n' \"$1\" \"${2-}\" >> \"$SH2_SYNC_FILE\"; }; export -f _sh_syncvar; " + "");
    for (String __a : args) __SH_ARGV.add(__a);
    System.out.println("=== Advanced Bash Idioms Examples ===");
    __SH_RC = 0;
    System.out.println();
    __SH_RC = 0;
    System.out.println("1. Nested loops with conditional logic and array manipulation:");
    __SH_RC = 0;
    __a_numbers = new ArrayList<>(List.of(new String[]{"1", "2", "3", "4", "5"}));
    __SH_RC = 0;
    __v_numbers = String.join(" ", __a_numbers);
    __SH_RC = 0;
    __a_letters = new ArrayList<>(List.of(new String[]{"a", "b", "c", "d", "e"}));
    __SH_RC = 0;
    __v_letters = String.join(" ", __a_letters);
    __SH_RC = 0;
    __v_num = "";
    for (String __it1 : new String[] {shAslice(__a_numbers, 0L, -1L)}) {
        __v_num = __it1;
        __v_letter = "";
        for (String __it2 : new String[] {shAslice(__a_letters, 0L, -1L)}) {
            __v_letter = __it2;
            if (((shNum(String.valueOf(shNum(__v_num))) > shNum(String.valueOf(3L))) && (!shEq(__v_letter, "c")))) {
                System.out.println(("") + "  Number " + __v_num + " with letter " + __v_letter + " (filtered)");
                __SH_RC = 0;
            } else { __SH_RC = 0; }
        }
    }
    System.out.println();
    __SH_RC = 0;
    System.out.println("2. Function with nested case statements and parameter expansion:");
    __SH_RC = 0;
    System.out.println(((__SH_ARGV = new ArrayList<>(List.of(new String[]{"string", "Hello"}))) != null ? process_data() : ""));
    __SH_RC = 0;
    System.out.println(((__SH_ARGV = new ArrayList<>(List.of(new String[]{"string", "Bye"}))) != null ? process_data() : ""));
    __SH_RC = 0;
    System.out.println(((__SH_ARGV = new ArrayList<>(List.of(new String[]{"number", "42"}))) != null ? process_data() : ""));
    __SH_RC = 0;
    System.out.println(((__SH_ARGV = new ArrayList<>(List.of(new String[]{"number", "17"}))) != null ? process_data() : ""));
    __SH_RC = 0;
    System.out.println();
    __SH_RC = 0;
    System.out.println("3. Complex conditional with command substitution and arithmetic:");
    __SH_RC = 0;
    __v_file_count = shCapture("find" + " " + shQuote(".") + " " + shQuote("-maxdepth") + " " + shQuote("1") + " " + shQuote("-type") + " " + shQuote("f") + " | " + "wc" + " " + shQuote("-l"));
    __v_dir_count = shCapture("find" + " " + shQuote(".") + " " + shQuote("-maxdepth") + " " + shQuote("1") + " " + shQuote("-type") + " " + shQuote("d") + " | " + "wc" + " " + shQuote("-l"));
    if (((shNum(String.valueOf(shNum(__v_file_count))) > shNum(String.valueOf(0L))) && (shNum(String.valueOf(shNum(__v_dir_count))) > shNum(String.valueOf(1L))))) {
        if (((shNum(__v_file_count) > shNum(__v_dir_count) ? 1L : 0L)) != 0) {
            System.out.println(("") + "  More files (" + __v_file_count + ") than directories (" + __v_dir_count + ")");
            __SH_RC = 0;
        } else {
            if (((shNum(__v_file_count) == shNum(__v_dir_count) ? 1L : 0L)) != 0) {
                System.out.println(("") + "  Equal count: " + __v_file_count + " files and " + __v_dir_count + " directories");
                __SH_RC = 0;
            } else {
                System.out.println(("") + "  More directories (" + __v_dir_count + ") than files (" + __v_file_count + ")");
                __SH_RC = 0;
            }
        }
    } else {
        System.out.println("  Insufficient items for comparison");
        __SH_RC = 0;
    }
    System.out.println();
    __SH_RC = 0;
    System.out.println("4. Nested here-documents with parameter expansion:");
    __SH_RC = 0;
    __v_user = "admin";
    __SH_RC = 0;
    __v_host = "localhost";
    __SH_RC = 0;
    __v_port = "22";
    __SH_RC = 0;
    System.out.print("    SSH Configuration:\n    $(cat <<'INNER'\n        User: $user\n        Host: $host\n        Port: $port\n        Status: $(ping -c 1 $host >/dev/null 2>&1 && echo \"Online\" || echo \"Offline\")\nINNER\n    )\n");
    __SH_RC = 0;
    System.out.println();
    __SH_RC = 0;
    System.out.println("5. Array processing with nested loops and conditional logic:");
    __SH_RC = 0;
    __SH_RC = 0;
    shAsetKey(__a_matrix, __k_matrix, "0,0", "1");
    shAsetKey(__a_matrix, __k_matrix, "0,1", "2");
    shAsetKey(__a_matrix, __k_matrix, "0,2", "3");
    shAsetKey(__a_matrix, __k_matrix, "1,0", "4");
    shAsetKey(__a_matrix, __k_matrix, "1,1", "5");
    shAsetKey(__a_matrix, __k_matrix, "1,2", "6");
    shAsetKey(__a_matrix, __k_matrix, "2,0", "7");
    shAsetKey(__a_matrix, __k_matrix, "2,1", "8");
    shAsetKey(__a_matrix, __k_matrix, "2,2", "9");
    __v_i = "";
    for (String __it3 : new String[] {"0", "1", "2"}) {
        __v_i = __it3;
        __v_j = "";
        for (String __it4 : new String[] {"0", "1", "2"}) {
            __v_j = __it4;
            __v_value = shAgetKey(__a_matrix, __k_matrix, "$i,$j");
            __SH_RC = 0;
            if ((shNum(String.valueOf(shNum(__v_value))) > shNum(String.valueOf(5L)))) {
                System.out.print(("") + "  [" + __v_value + "] ");
                __SH_RC = 0;
            } else {
                System.out.print(("") + "  " + __v_value + " ");
                __SH_RC = 0;
            }
        }
        System.out.println();
        __SH_RC = 0;
    }
    System.out.println();
    __SH_RC = 0;
    System.out.println("6. Process substitution with nested commands and error handling:");
    __SH_RC = 0;
    {
        System.out.println(("") + "  First word: " + shStripLongestSuffix(shEnv("test_string"), " *"));
        __SH_RC = 0;
        System.out.println(("") + "  Last word: " + shStripLongestPrefix(shEnv("test_string"), "* "));
        __SH_RC = 0;
        System.out.println(("") + "  Middle: " + shStripShortestPrefix(shEnv("test_string"), "* "));
        __SH_RC = 0;
        System.out.println(("") + "  Middle: " + shStripShortestSuffix(shEnv("test_string"), " *"));
        __SH_RC = 0;
        System.out.println(("") + "  Uppercase: " + shUpperAll(shEnv("test_string")));
        __SH_RC = 0;
        System.out.println(("") + "  Lowercase: " + shLowerAll(shEnv("test_string")));
        __SH_RC = 0;
        System.out.println(("") + "  Capitalize: " + shUpperFirst(shEnv("test_string")));
        __SH_RC = 0;
        System.out.println();
        __SH_RC = 0;
        System.out.println("11. Complex arithmetic with nested expressions:");
        __SH_RC = 0;
        __v_a = "10";
        __SH_RC = 0;
        __v_b = "5";
        __SH_RC = 0;
        __v_c = "3";
        __SH_RC = 0;
        __v_result = String.valueOf((((shNum(__v_a) + shNum(__v_b)) * shNum(__v_c)) - shDiv(shMod(shNum(__v_a), shNum(__v_b)), shNum(__v_c))));
        __SH_RC = 0;
        System.out.println("  Expression: (a + b) * c - (a % b) / c");
        __SH_RC = 0;
        System.out.println(("") + "  Values: a=" + __v_a + ", b=" + __v_b + ", c=" + __v_c);
        __SH_RC = 0;
        System.out.println(("") + "  Result: " + __v_result);
        __SH_RC = 0;
        if (((((shNum(__v_a) > shNum(__v_b) ? 1L : 0L) != 0 && (shNum(__v_b) < shNum(__v_c) ? 1L : 0L) != 0 ? 1L : 0L) != 0 || (shMod(shNum(__v_a), 2L) == 0L ? 1L : 0L) != 0 ? 1L : 0L)) != 0) {
            System.out.println("  Complex condition met: a > b AND (b < c OR a is even)");
            __SH_RC = 0;
        } else { __SH_RC = 0; }
        System.out.println();
        __SH_RC = 0;
        System.out.println("12. Nested command substitution with error handling:");
        __SH_RC = 0;
        System.out.println(("") + "  Current directory: " + shCapture("pwd"));
        __SH_RC = 0;
        System.out.println(("") + "  Parent directory: " + shCapture("dirname" + " " + shQuote(shCapture("pwd"))));
        __SH_RC = 0;
        System.out.println(("") + "  Home directory: " + shCapture("dirname" + " " + shQuote(shCapture("dirname" + " " + shQuote(shCapture("pwd"))))));
        __SH_RC = 0;
        __v_file_info = shCapture("stat" + " " + shQuote("-c") + " " + shQuote("%s %y") + " " + shQuote("nonexistent_file") + " 2> " + shQuote("/dev/null") + " || " + "echo" + " " + shQuote("File not found"));
        System.out.println(("") + "  File info: " + __v_file_info);
        __SH_RC = 0;
        System.out.println();
        __SH_RC = 0;
    }
    System.out.println("=== Advanced Bash Idioms Examples Complete ===");
    __SH_RC = 0;
    for (Thread __t : __SH_BG) { try { __t.join(); } catch (InterruptedException __ie) { } }
    System.exit((int) __SH_RC);
}
    static String process_data() throws Exception {
        List<String> __saved = new ArrayList<>(__SH_ARGV);
        try {
        __v_data_type = shArg(0);
        __SH_RC = 0;
        __v_value = shArg(1);
        __SH_RC = 0;
        if (shFnmatch("string", ("" + __v_data_type))) {
            if (shFnmatch("hello", ("" + shLowerAll(__v_value))) || shFnmatch("hi", ("" + shLowerAll(__v_value)))) {
                __SH_RC = 0;
                return ("") + "  Greeting detected: " + __v_value;
            } else if (shFnmatch("bye", ("" + shLowerAll(__v_value))) || shFnmatch("goodbye", ("" + shLowerAll(__v_value)))) {
                __SH_RC = 0;
                return ("") + "  Farewell detected: " + __v_value;
            } else if (shFnmatch("*", ("" + shLowerAll(__v_value)))) {
                __SH_RC = 0;
                return ("") + "  Unknown string: " + __v_value;
            }
        } else if (shFnmatch("number", ("" + __v_data_type))) {
            if ((shRun("[[ " + shQuote("" + __v_value) + " " + "=~" + " " + "^[0-9]+$" + " ]]") == 0)) {
                if (((shMod(shNum(__v_value), 2L) == 0L ? 1L : 0L)) != 0) {
                    __SH_RC = 0;
                    return ("") + "  Even number: " + __v_value;
                } else {
                    __SH_RC = 0;
                    return ("") + "  Odd number: " + __v_value;
                }
            } else {
                __SH_RC = 0;
                return ("") + "  Invalid number: " + __v_value;
            }
        } else if (shFnmatch("*", ("" + __v_data_type))) {
            __SH_RC = 0;
            return ("") + "  Unknown data type: " + __v_data_type;
        }
        } finally { __SH_ARGV = __saved; }
        return "";
    }

    static String shCwd() { return __SH_CWD; }
    static String shAbs(String p) {
        if (p.isEmpty() || p.startsWith("/")) return p;
        return __SH_CWD + "/" + p;
    }
    /// A shell variable the JAVA side may not hold (the child sets it):
    /// an exported/tracked value first, then the process environment.
    static String shEnv(String n) {
        String v = __SH_EXPORTS.get(n);
        if (v == null) v = __SH_ENV.get(n);
        if (v == null) v = System.getenv(n);
        return v == null ? "" : v;
    }

    static long shLen(String s) {
        return s.codePointCount(0, s.length());
    }

    static long shNum(String s) {
        try { return Long.parseLong(s.trim()); } catch (Exception e) {
            try { return (long) Double.parseDouble(s.trim()); } catch (Exception e2) { return 0L; }
        }
    }

    static String shArg(int i) {
        return (i >= 0 && i < __SH_ARGV.size()) ? __SH_ARGV.get(i) : "";
    }

    static long shShift(int n) {
        for (int i = 0; i < n && !__SH_ARGV.isEmpty(); i++) __SH_ARGV.remove(0);
        return 0L;
    }

    static long shCd(String dir) {
        if (dir.isEmpty()) dir = shEnv("HOME");
        File d = new File(dir);
        if (!d.isDirectory()) { System.err.println("cd: " + dir + ": No such file or directory"); return 1L; }
        System.setProperty("user.dir", d.getAbsolutePath());
        __SH_CWD = d.getAbsolutePath();
        return 0L;
    }

    /// `cat <<'DELIM'` reads the heredoc BODY from the lines after the
    /// command, so the command text must end on its terminator line.
    /// A trailing newline would make cat read the terminator as body text
    /// (and then hit EOF mid-heredoc).
    static String shTrimNL(String s) {
        int z = s.length();
        while (z > 0 && (s.charAt(z - 1) == '\n' || s.charAt(z - 1) == '\r')) z--;
        // heredoc terminator: the body's own trailing newlines are data
        int p = z;
        while (p > 0 && s.charAt(p - 1) != '\n') p--;
        if (s.startsWith("SH2EOF", p)) return s.substring(0, z);
        return s;
    }
    /// The process environment as the KERNEL holds it. `System.getenv()`
    /// silently drops entries whose names Java cannot represent — notably
    /// bash's exported-function entries (`BASH_FUNC_name%%=() { … }`), which
    /// a child `bash -c` needs to see `export -f`ed helpers.
    static Map<String, String> shRealEnviron() {
        Map<String, String> m = new LinkedHashMap<>();
        try {
            byte[] b = Files.readAllBytes(Paths.get("/proc/self/environ"));
            int start = 0;
            for (int i = 0; i <= b.length; i++) {
                if (i == b.length || b[i] == 0) {
                    if (i > start) {
                        String kv = new String(b, start, i - start, StandardCharsets.ISO_8859_1);
                        int eq = kv.indexOf('=');
                        if (eq > 0) m.put(kv.substring(0, eq), kv.substring(eq + 1));
                    }
                    start = i + 1;
                }
            }
        } catch (Exception e) { m.putAll(System.getenv()); }
        return m;
    }
    static long shRun(String cmdline) {
        try {
            if (System.getenv("SH2_JDBG") != null) System.err.println("SH2RUN: " + cmdline);


            ProcessBuilder pb = new ProcessBuilder("bash", "-c", shTrimNL(cmdline));
            pb.directory(new File(shCwd()));
            // ProcessBuilder's environment map starts EMPTY; filling it from
            // scratch drops the inherited `BASH_FUNC_*` entries (exported
            // functions — `export -f _sh_syncvar` must reach the child). Seed
            // from the real environment, then overlay the shell's vars.
            Map<String, String> penv = pb.environment();
            penv.putAll(shRealEnviron());
            penv.putAll(__SH_EXPORTS);
            penv.putAll(__SH_ENV);
            // the loop-var report channel (a java property, not an env var)
            penv.put("SH2_SYNC_FILE", shSyncFile().getAbsolutePath());
            // child shEnvSet writes land in one file the parent folds back in
            try { File __sf = shSyncFile(); if (__sf.exists()) __sf.delete(); } catch (Exception e) { }
            // every shell variable is visible to a child as if exported, so a
            // command text that reads `$line` (a loop variable the child
            // itself just set, or a plain script var) sees the real value
            pb.environment().putAll(__SH_ENV);
            pb.redirectErrorStream(false);
            pb.inheritIO();
            Process p = pb.start();
            // a loop writes its vars to a file; fold them into __SH_ENV
            int rc = p.waitFor();
            try {
                File sf = shSyncFile();
                if (sf.exists()) {
                    for (String line : Files.readAllLines(sf.toPath(), StandardCharsets.ISO_8859_1)) {
                        int us = line.indexOf(' ');
                        if (us > 0) __SH_ENV.put(line.substring(0, us), line.substring(us + 1));
                    }
                    sf.delete();
                }
            } catch (Exception e) { }
            __SH_RC = rc;
            return rc;
        } catch (Exception e) {
            __SH_RC = 127;
            return 127L;
        }
    }

    static long shRunEval(String code) {
        return shRun(code);
    }

    static String shCapture(String cmdline) {
        try {
            ProcessBuilder pb = new ProcessBuilder("bash", "-c", shTrimNL(cmdline));
            pb.directory(new File(shCwd()));
            // ProcessBuilder's environment map starts EMPTY; filling it from
            // scratch drops the inherited `BASH_FUNC_*` entries (exported
            // functions — `export -f _sh_syncvar` must reach the child). Seed
            // from the real environment, then overlay the shell's vars.
            Map<String, String> penv = pb.environment();
            penv.putAll(shRealEnviron());
            penv.putAll(__SH_EXPORTS);
            penv.putAll(__SH_ENV);
            // the loop-var report channel (a java property, not an env var)
            penv.put("SH2_SYNC_FILE", shSyncFile().getAbsolutePath());
            // child shEnvSet writes land in one file the parent folds back in
            try { File __sf = shSyncFile(); if (__sf.exists()) __sf.delete(); } catch (Exception e) { }
            // stdin MUST be inherited: the default is a never-written pipe,
            // which deadlocks any captured command that reads stdin
            pb.redirectInput(ProcessBuilder.Redirect.INHERIT);
            pb.redirectErrorStream(false);
            Process p = pb.start();
            byte[] out = p.getInputStream().readAllBytes();
            p.getErrorStream().readAllBytes();
            int rc = p.waitFor();
            __SH_RC = rc;
            String s = new String(out, StandardCharsets.UTF_8);
            while (s.endsWith("\n") || s.endsWith("\r")) s = s.substring(0, s.length() - 1);
            return s;
        } catch (Exception e) {
            __SH_RC = 127;
            return "";
        }
    }

    static String shPrintf(String fmt, String[] args) {
        StringBuilder sb = new StringBuilder();
        // unescape backslash sequences in the literal first
        StringBuilder f = new StringBuilder();
        for (int i = 0; i < fmt.length(); i++) {
            char c = fmt.charAt(i);
            if (c == '\\' && i + 1 < fmt.length()) {
                char n = fmt.charAt(++i);
                switch (n) {
                    case 'n': f.append('\n'); break;
                    case 't': f.append('\t'); break;
                    case 'r': f.append('\r'); break;
                    case '\\': f.append('\\'); break;
                    default: f.append('\\').append(n);
                }
            } else f.append(c);
        }
        int specs = 0;
        for (int i = 0; i < f.length(); i++) {
            if (f.charAt(i) == '%' && i + 1 < f.length()) {
                char n = f.charAt(i + 1);
                if (n != '%') specs++;
                i++;
            }
        }
        int ai = 0;
        do {
            int used = 0;
            for (int i = 0; i < f.length(); i++) {
                char c = f.charAt(i);
                if (c == '%' && i + 1 < f.length()) {
                    char n = f.charAt(++i);
                    if (n == '%') { sb.append('%'); continue; }
                    // flags + width: [-0-9]* before the conversion char
                    int wstart = i;
                    while (i + 1 < f.length() && (f.charAt(i) == '-' || Character.isDigit(f.charAt(i)))) i++;
                    String fw = f.substring(wstart, i);
                    n = f.charAt(i);
                    boolean leftJust = fw.contains("-");
                    int width = 0;
                    try { String dg = fw.replace("-", ""); if (!dg.isEmpty()) width = Integer.parseInt(dg); }
                    catch (Exception e2) { width = 0; }
                    String arg = ai < args.length ? args[ai] : "";
                    used++;
                    if (n == 'd' || n == 'i') {
                        try { sb.append(Long.parseLong(arg.trim())); } catch (Exception e) { sb.append("0"); }
                        if (ai < args.length) ai++;
                    } else if (n == 's') {
                        StringBuilder padded = new StringBuilder(arg);
                        while (padded.length() < width) {
                            if (leftJust) padded.append(' '); else padded.insert(0, ' ');
                        }
                        sb.append(padded);
                        if (ai < args.length) ai++;
                    } else if (n == 'b') {
                        sb.append(arg.replace("\\n", "\n").replace("\\t", "\t"));
                        if (ai < args.length) ai++;
                    } else {
                        sb.append(arg);
                        if (ai < args.length) ai++;
                    }
                } else sb.append(c);
            }
            if (args.length == 0 || used == 0) break;
        } while (ai < args.length);
        return sb.toString();
    }

    static String shEscapes(String s) {
        return s.replace("\\n", "\n").replace("\\t", "\t").replace("\\\\", "\\");
    }

    static String shSubstr(String s, long off, long len) {
        int[] cp = s.codePoints().toArray();
        long start = off < 0 ? cp.length + off : off;
        if (start < 0) start = 0;
        if (start > cp.length) return "";
        long end = len < 0 ? cp.length : start + len;
        if (end > cp.length) end = cp.length;
        if (end <= start) return "";
        return new String(cp, (int) start, (int) (end - start));
    }

    static boolean shFnmatch(String pat, String s) {
        if (pat.indexOf('(') >= 0 && pat.matches(".*[!@?+*]\\(.*")) {
            try {
                StringBuilder re = new StringBuilder();
                shExtglobToRegex(pat, re);
                return s.matches(re.toString());
            } catch (Exception e) { /* fall through to plain fnmatch */ }
        }
        return shFnmatchImpl(pat.codePoints().toArray(), s, 0, 0);
    }

    /** Translate a bash extglob pattern (!(x) @(x) ?(x) +(x) *(x)) to Java regex. */
    static void shExtglobToRegex(String pat, StringBuilder out) {
        int i = 0;
        while (i < pat.length()) {
            char c = pat.charAt(i);
            if ((c == '!' || c == '@' || c == '?' || c == '+' || c == '*')
                && i + 1 < pat.length() && pat.charAt(i + 1) == '(') {
                int depth = 1; int j = i + 2;
                while (j < pat.length() && depth > 0) {
                    if (pat.charAt(j) == '(') depth++;
                    if (pat.charAt(j) == ')') depth--;
                    j++;
                }
                String inner = pat.substring(i + 2, j - 1);
                // translate alternatives separately
                java.util.List<String> alts = new ArrayList<>();
                StringBuilder cur = new StringBuilder(); int d2 = 0;
                for (char x : inner.toCharArray()) {
                    if (x == '(') d2++;
                    if (x == ')') d2--;
                    if (x == '|' && d2 == 0) { alts.add(cur.toString()); cur.setLength(0); }
                    else cur.append(x);
                }
                alts.add(cur.toString());
                StringBuilder altsRe = new StringBuilder();
                for (int k = 0; k < alts.size(); k++) {
                    if (k > 0) altsRe.append('|');
                    StringBuilder one = new StringBuilder();
                    shExtglobToRegex(alts.get(k), one);
                    altsRe.append("(?:").append(one).append(")");
                }
                switch (c) {
                    case '!': out.append("(?:(?!").append(altsRe).append(").)*"); break;
                    case '@': out.append("(?:").append(altsRe).append(")"); break;
                    case '?': out.append("(?:").append(altsRe).append(")?"); break;
                    case '+': out.append("(?:").append(altsRe).append(")+"); break;
                    default:  out.append("(?:").append(altsRe).append(")*");
                }
                i = j;
                continue;
            }
            switch (c) {
                case '*': out.append(".*"); break;
                case '?': out.append('.'); break;
                case '.': out.append("\\."); break;
                case '\\': out.append("\\\\"); break;
                case '[': out.append('['); break;
                case ']': out.append(']'); break;
                case '^': out.append("\\^"); break;
                case '$': out.append("\\$"); break;
                case '(': case ')': case '{': case '}':
                case '+': case '|':
                    if (c=='['||c==']') { out.append(c); break; }
                    out.append('\\').append(c); break;
                default: out.append(c);
            }
            i++;
        }
    }

    static boolean shFnmatchImpl(int[] p, String s, int pi, int si) {
        int[] t = s.codePoints().toArray();
        while (pi < p.length) {
            int c = p[pi];
            if (c == '*') {
                for (int k = si; k <= t.length; k++)
                    if (shFnmatchImpl(p, s, pi + 1, k)) return true;
                return false;
            } else if (c == '?') {
                if (si >= t.length) return false;
                pi++; si++;
            } else if (c == '[') {
                if (si >= t.length) return false;
                int j = pi + 1;
                boolean neg = false;
                if (j < p.length && (p[j] == '!' || p[j] == '^')) { neg = true; j++; }
                boolean matched = false;
                boolean first = true;
                while (j < p.length && (p[j] != ']' || first)) {
                    first = false;
                    if (j + 2 < p.length && p[j + 1] == '-' && p[j + 2] != ']') {
                        if (t[si] >= p[j] && t[si] <= p[j + 2]) matched = true;
                        j += 3;
                    } else {
                        if (t[si] == p[j]) matched = true;
                        j++;
                    }
                }
                if (j < p.length && p[j] == ']') j++;
                if (matched != neg) { pi = j + (j < p.length && p[j] == ']' ? 1 : 0); si++; pi = j; }
                else return false;
            } else if (c == '\\') {
                if (pi + 1 >= p.length || si >= t.length || p[pi + 1] != t[si]) return false;
                pi += 2; si++;
            } else {
                if (si >= t.length || t[si] != c) return false;
                pi++; si++;
            }
        }
        return si == t.length;
    }

    static String shStripShortestPrefix(String s, String pat) {
        int[] cp = s.codePoints().toArray();
        for (int k = 1; k <= cp.length; k++)
            if (shFnmatch(pat, new String(cp, 0, k))) return new String(cp, k, cp.length - k);
        return s;
    }
    static String shStripLongestPrefix(String s, String pat) {
        int[] cp = s.codePoints().toArray();
        for (int k = cp.length; k >= 1; k--)
            if (shFnmatch(pat, new String(cp, 0, k))) return new String(cp, k, cp.length - k);
        return s;
    }
    static String shStripShortestSuffix(String s, String pat) {
        int[] cp = s.codePoints().toArray();
        for (int k = cp.length - 1; k >= 0; k--)
            if (shFnmatch(pat, new String(cp, k, cp.length - k))) return new String(cp, 0, k);
        return s;
    }
    static String shStripLongestSuffix(String s, String pat) {
        int[] cp = s.codePoints().toArray();
        for (int k = 0; k <= cp.length; k++)
            if (shFnmatch(pat, new String(cp, k, cp.length - k))) return new String(cp, 0, k);
        return s;
    }

    static String shReplaceAll(String s, String pat, String rep) {
        StringBuilder re = new StringBuilder();
        for (char c : pat.toCharArray()) {
            if ("\\.[]{}()*+-?^$|".indexOf(c) >= 0) re.append('\\');
            re.append(c);
        }
        return s.replaceAll(re.toString(), java.util.regex.Matcher.quoteReplacement(rep));
    }
    static String shReplaceFirst(String s, String pat, String rep) {
        StringBuilder re = new StringBuilder();
        for (char c : pat.toCharArray()) {
            if ("\\.[]{}()*+-?^$|".indexOf(c) >= 0) re.append('\\');
            re.append(c);
        }
        return s.replaceFirst(re.toString(), java.util.regex.Matcher.quoteReplacement(rep));
    }

    static String shUpperAll(String s) { return s.toUpperCase(); }
    static String shLowerAll(String s) { return s.toLowerCase(); }
    static String shUpperFirst(String s) {
        if (s.isEmpty()) return s;
        int fc = s.codePointAt(0);
        return new String(Character.toChars(Character.toUpperCase(fc))) + s.substring(Character.charCount(fc));
    }
    static String shLowerFirst(String s) {
        if (s.isEmpty()) return s;
        int fc = s.codePointAt(0);
        return new String(Character.toChars(Character.toLowerCase(fc))) + s.substring(Character.charCount(fc));
    }

    static String shBasename(String s) {
        while (s.endsWith("/") && s.length() > 1) s = s.substring(0, s.length() - 1);
        // An all-slash input ("/" or "//") basenames to "/" — the naive
        // substring(1) would yield "" (verified against bash).
        if (s.equals("/")) return "/";
        int i = s.lastIndexOf('/');
        return i < 0 ? s : s.substring(i + 1);
    }

    static String shDirname(String s) {
        // GNU: strip trailing '/'s first, then the last component; a
        // pathless word is "."; the prefix is re-stripped and "" -> "/".
        // (The naive lastIndexOf-only form got "a/b/" -> "a/b" wrong.)
        while (s.length() > 1 && s.endsWith("/")) s = s.substring(0, s.length() - 1);
        int i = s.lastIndexOf('/');
        if (i < 0) return ".";
        String d = s.substring(0, i);
        while (d.length() > 1 && d.endsWith("/")) d = d.substring(0, d.length() - 1);
        return d.isEmpty() ? "/" : d;
    }

    static long shDiv(long a, long b) {
        if (b == 0) { System.err.println("division by 0"); System.exit(1); }
        return a / b;
    }
    static long shMod(long a, long b) {
        if (b == 0) { System.err.println("division by 0"); System.exit(1); }
        return a % b;
    }

    static long shPow(long a, long b) {
        long r = 1;
        for (long i = 0; i < b; i++) r *= a;
        return r;
    }

    static boolean shFtype(String kind, String path) {
        File f = new File(shAbs(path));
        switch (kind) {
            case "f": return f.isFile();
            case "d": return f.isDirectory();
            case "e": return f.exists();
            case "s": return f.isFile() && f.length() > 0;
            case "r": return f.canRead();
            case "w": return f.canWrite();
            case "x": return f.canExecute();
            case "L": try { return !f.getCanonicalPath().equals(f.getAbsolutePath()); }
                      catch (Exception e) { return false; }
            case "p": case "b": case "c": case "S":
                try {
                    String ft = (String) java.nio.file.Files.getAttribute(
                        java.nio.file.Paths.get(shAbs(path)), "unix:type",
                        java.nio.file.LinkOption.NOFOLLOW_LINKS);
                    if (kind.equals("p")) return "fifo".equals(ft);
                    if (kind.equals("b")) return "block".equals(ft);
                    if (kind.equals("c")) return "character".equals(ft);
                    if (kind.equals("S")) return "socket".equals(ft);
                    return false;
                } catch (Exception e) { return false; }
            case "g": case "k": case "u":
                try {
                    Integer m = (Integer) java.nio.file.Files.readAttributes(
                        java.nio.file.Paths.get(shAbs(path)), "unix:mode").get("mode");
                    int bit = (kind.equals("g")) ? 02000 : (kind.equals("k") ? 01000 : 04000);
                    return (m != null && (m & bit) != 0);
                } catch (Exception e) { return false; }
            case "O":
                try {
                    return java.nio.file.Files.getOwner(
                        java.nio.file.Paths.get(shAbs(path))).getName()
                        .equals(System.getProperty("user.name"));
                } catch (Exception e) { return false; }
            case "G":
                try {
                    return ((java.nio.file.attribute.PosixFileAttributes)
                        java.nio.file.Files.readAttributes(
                            java.nio.file.Paths.get(shAbs(path)),
                            java.nio.file.attribute.PosixFileAttributes.class))
                        .group().getName().equals(System.getProperty("user.name"));
                } catch (Exception e) { return false; }
            case "N":
                try {
                    long mt = ((java.nio.file.attribute.FileTime)
                        java.nio.file.Files.getAttribute(
                            java.nio.file.Paths.get(shAbs(path)), "lastModifiedTime")).toMillis();
                    long at = ((java.nio.file.attribute.FileTime)
                        java.nio.file.Files.getAttribute(
                            java.nio.file.Paths.get(shAbs(path)), "lastAccessTime")).toMillis();
                    return mt > at;
                } catch (Exception e) { return false; }
            default: return false;
        }
    }
    static long shMtime(String path) {
        File f = new File(shAbs(path));
        return f.exists() ? f.lastModified() : -1L;
    }

    static String shReadln() {
        try {
            // IMPORTANT: hasNextLine() BLOCKS when stdin is an open-but-empty
            // pipe (the GATE wraps every run with pipes it never closes, so
            // a plain read hung forever — 012 timed out). System.in is the
            // ONLY stream that can block this way (File/StringReader sources
            // report EOF immediately), so byte-probe just it.
            if (__SH_IN == null) return "";
            return __SH_IN.nextLine();
        } catch (java.util.NoSuchElementException e) { return ""; }
          catch (Exception e) { return ""; }
    }

    static String[] shReadSplit(String line, String ifs, int n) {
        // `read` field splitting: null line (EOF) -> all empty; no names
        // edge (n==0) -> empty. With an IFS delimiter: split on any of its
        // chars (non-whitespace IFS) or runs of whitespace (default/blank
        // IFS); excess fields merge into the LAST var (bash semantics).
        String[] out = new String[Math.max(n, 0)];
        java.util.Arrays.fill(out, "");
        if (line == null || n <= 0) return out;
        java.util.List<String> parts = new java.util.ArrayList<>();
        if (ifs.isEmpty()) {
            for (String p : line.trim().split("\\s+")) {
                if (!p.isEmpty()) parts.add(p);
            }
        } else {
            boolean ifsWs = false;
            for (int i = 0; i < ifs.length(); i++) {
                if (Character.isWhitespace(ifs.charAt(i))) { ifsWs = true; break; }
            }
            if (ifsWs) {
                for (String p : line.trim().split("\\s+")) {
                    if (!p.isEmpty()) parts.add(p);
                }
            } else {
                StringBuilder cur = new StringBuilder();
                for (int i = 0; i < line.length(); i++) {
                    char c = line.charAt(i);
                    if (ifs.indexOf(c) >= 0) { parts.add(cur.toString()); cur.setLength(0); }
                    else cur.append(c);
                }
                parts.add(cur.toString());
            }
        }
        for (int i = 0; i < n; i++) {
            if (i < parts.size()) {
                if (i == n - 1) {
                    // last var absorbs the remainder with single spaces
                    StringBuilder b = new StringBuilder(parts.get(i));
                    for (int j = i + 1; j < parts.size(); j++) b.append(' ').append(parts.get(j));
                    out[i] = b.toString();
                } else out[i] = parts.get(i);
            }
        }
        return out;
    }

    static java.util.Map<String, String> __dyn = new java.util.LinkedHashMap<>();
    static long shSourceFile(String file, String[] names) {
        // `.`/`source` shares state: serialize java scalars/arrays into a
        // child bash, source the file there, read the changes back.
        // Protocol: base64 lines (no quoting pain), scalars SH2V, indexed
        // array elements SH2A. Assoc arrays are out of scope.
        try {
            StringBuilder setup = new StringBuilder();
            for (String n : names) {
                if (n.startsWith("a:")) {
                    String v = n.substring(2);
                    java.lang.reflect.Field fv = Sh2Program.class.getDeclaredField("__a_" + v);
                    @SuppressWarnings("unchecked")
                    java.util.List<String> a = (java.util.List<String>) fv.get(null);
                    setup.append(v).append("=(); ");
                    for (String e : a) {
                        setup.append(v).append("+=(").append(shQuoteBash(e)).append(") ");
                    }
                } else {
                    String v = n.startsWith("s:") ? n.substring(2) : n;
                    java.lang.reflect.Field f = Sh2Program.class.getDeclaredField("__v_" + v);
                    String val = (String) f.get(null);
                    setup.append(v).append("=").append(shQuoteBash(val)).append(" ");
                }
            }
            String names_arg = "";
            for (String n : names) {
                String v = n.startsWith("a:") ? n.substring(2) : (n.startsWith("s:") ? n.substring(2) : n);
                names_arg += v + " ";
            }
            String script = setup.toString()
                + "__before=$(compgen -v | sort); "
                + "source " + shQuoteBash(file) + "; __rc=$?; "
                + "__after=$(compgen -v | sort); "
                + "__new=$(comm -13 <(echo \"$__before\") <(echo \"$__after\") | grep -v '^__'); "
                + "for __v in " + names_arg + " $__new; do "
                + "if declare -p $__v 2>/dev/null | grep -q 'declare -a'; then "
                + "eval 'for __i in \"${!$__v[@]}\"; do __ref=$__v[$__i]; printf \"SH2A\\037%s\\037%s\\037%s\\n\" \"$__v\" \"$__i\" \"$(printf %s \"${!__ref}\" | base64 -w 0)\"; done'; "
                + "else printf 'SH2V\\037%s\\037%s\\n' \"$__v\" \"$(printf %s \"${!__v}\" | base64 -w 0)\"; fi; done; "
                + "exit $__rc";
            ProcessBuilder pb = new ProcessBuilder("bash", "-c", script);
            pb.directory(new File(shCwd()));
            pb.environment().putAll(__SH_EXPORTS);
            pb.environment().putAll(__SH_ENV);
            // child shEnvSet writes land in one file the parent folds back in
            try { File __sf = shSyncFile(); if (__sf.exists()) __sf.delete(); } catch (Exception e) { }
            pb.redirectErrorStream(false);
            Process p = pb.start();
            byte[] out = p.getInputStream().readAllBytes();
            p.getErrorStream().readAllBytes();
            int rc = p.waitFor();
            String s = new String(out, java.nio.charset.StandardCharsets.UTF_8);
            for (String line : s.split("\n")) {
                String[] f = line.split("\037", -1);
                if (f.length == 3 && f[0].equals("SH2V")) {
                    String val = new String(java.util.Base64.getDecoder().decode(f[2]),
                                            java.nio.charset.StandardCharsets.UTF_8);
                    setShVar(f[1], val);
                } else if (f.length == 4 && f[0].equals("SH2A")) {
                    String val = new String(java.util.Base64.getDecoder().decode(f[3]),
                                            java.nio.charset.StandardCharsets.UTF_8);
                    setShArr(f[1], Integer.parseInt(f[2]), val);
                }
            }
            __SH_RC = rc;
            return rc;
        } catch (Exception e) {
            __SH_RC = 127;
            return 127L;
        }
    }
    static String shQuoteBash(String w) {
        return "'" + w.replace("'", "'\\''") + "'";
    }
    static void setShVar(String n, String v) {
        try {
            java.lang.reflect.Field f = Sh2Program.class.getDeclaredField("__v_" + n);
            f.set(null, v);
        } catch (Exception e) {
            __dyn.put(n, v);
        }
    }
    static void setShArr(String n, int i, String v) {
        try {
            java.lang.reflect.Field fa = Sh2Program.class.getDeclaredField("__a_" + n);
            @SuppressWarnings("unchecked")
            java.util.List<String> a = (java.util.List<String>) fa.get(null);
            while (a.size() <= i) a.add("");
            a.set(i, v);
        } catch (Exception e) {
            __dyn.put(n + "[" + i + "]", v);
        }
    }

    static List<String> shSplit(long v) { return shSplit(String.valueOf(v)); }
    static List<String> shSplit(String s) {
        if (s.isEmpty()) return new ArrayList<>();
        List<String> out = new ArrayList<>(Arrays.asList(s.split("[ \\t\\n]+")));
        // trailing separators produce a trailing "" in Java's split
        while (!out.isEmpty() && out.get(out.size() - 1).isEmpty()) out.remove(out.size() - 1);
        return out;
    }

    static void shAset(List<String> a, long idx, String val) {
        while (a.size() <= idx) a.add("");
        a.set((int) idx, val);
    }

    static String shAget(List<String> a, long idx) {
        long i = idx < 0 ? a.size() + idx : idx;
        if (i < 0 || i >= a.size()) return "";
        return a.get((int) i);
    }

    static void shAsetKey(List<String> a, List<String> k, String key, String val) {
        int i = k.indexOf(key);
        if (i < 0) { k.add(key); a.add(val); }
        else a.set(i, val);
    }

    static String shAgetKey(List<String> a, List<String> k, String key) {
        int i = k.indexOf(key);
        if (i < 0 || i >= a.size()) return "";
        return a.get(i);
    }

    static void shWriteFile(String path, String content, boolean append) throws IOException {
        if (append) Files.write(Paths.get(shAbs(path)), content.getBytes(StandardCharsets.UTF_8),
                                StandardOpenOption.CREATE, StandardOpenOption.APPEND);
        else Files.write(Paths.get(shAbs(path)), content.getBytes(StandardCharsets.UTF_8));
    }

    static PrintStream shSwapOut(PrintStream ps) {
        PrintStream old = System.out;
        old.flush();
        System.setOut(ps);
        return old;
    }
    static void shRestoreOut(PrintStream ps) { System.out.flush(); System.setOut(ps); }

    static PrintStream shSwapErr(PrintStream ps) {
        PrintStream old = System.err;
        old.flush();
        System.setErr(ps);
        return old;
    }
    static void shRestoreErr(PrintStream ps) { System.err.flush(); System.setErr(ps); }
    static PrintStream shNullStream() { return new PrintStream(OutputStream.nullOutputStream()); }

    static Scanner shSwapIn(Scanner sc) {
        // `new Scanner(any-empty-string-source)` is an EAGER-failing
        // reader: Scanner throws NoSuchElementException / returns null-gunk
        // on its first read (this hung Sh2Program.java: `shSwapIn(new
        // Scanner(new File(...)))` blocks on readLine() when the file is
        // empty — 012 timed out at the gate). Close the old first then swap.
        Scanner old = __SH_IN;
        __SH_IN = sc;
        return old;
    }
    static void shRestoreIn(Scanner sc) {
        // careful: closing System.in's Scanner makes System.in unusable
        // afterwards, but the parent's __SH_IN here is ALWAYS a File/string
        // Scanner (the main stdin path never swaps, it IS stdin) — restore
        // first, close the swapped-out one if it isn't the primordial stdin.
        try { Scanner cur = __SH_IN; __SH_IN = sc; try { if (cur != null && cur != null) cur.close(); } catch (Exception e) { } } catch (Exception e) { __SH_IN = sc; }
    }


    static boolean shRegex(String pat, String flags) { return false; }

    static java.util.Iterator<String> shForEachLine(String path) {
        try {
            java.io.BufferedReader r = new java.io.BufferedReader(
                new java.io.InputStreamReader(new java.io.FileInputStream(path), java.nio.charset.StandardCharsets.UTF_8));
            java.util.List<String> lines = new java.util.ArrayList<>();
            String l;
            while ((l = r.readLine()) != null) lines.add(l);
            r.close();
            return lines.iterator();
        } catch (java.io.IOException e) {
            // an unreadable file yields no lines (bash's loop body never runs)
            return new java.util.ArrayList<String>().iterator();
        }
    }

    static long shContains(String hay, String needle) {
        return hay.contains(needle) ? 1L : 0L;
    }

    static String shQuote(String w) {
        if (w.isEmpty()) return "''";
        boolean plain = true;
        for (char c : w.toCharArray())
            if (!(Character.isLetterOrDigit(c) || "_-./=:@%^+,~".indexOf(c) >= 0)) { plain = false; break; }
        if (plain) return w;
        return "'" + w.replace("'", "'\\''") + "'";
    }

    static boolean shDeclared(String n) { return true; }

    static String shErrIfEmpty(String v, String msg) {
        if (v.isEmpty()) { System.err.println(msg); System.exit(1); }
        return v;
    }

    static boolean shRegexMatch(String s, String re) {
        try { return s.matches(re); } catch (Exception e) { return false; }
    }

    static boolean shEq(String a, String b) {
        return __SH_NOCASE ? a.equalsIgnoreCase(b) : a.equals(b);
    }

    static java.util.Set<String> __SH_SET = java.util.Collections.synchronizedSet(new java.util.LinkedHashSet<>());
    static boolean shTestRc(boolean b) {
        __SH_RC = b ? 0 : 1;
        return b;
    }

    static File shSyncFile() {
        String p = System.getenv("SH2_SYNC_FILE");
        if (p == null) p = System.getProperty("java.io.tmpdir") + "/.sh2_sync_" + ProcessHandle.current().pid();
        return new File(p);
    }
    static String shEnvSet(String n, String v) {
        __SH_ENV.put(n, v);
        // `${v+word}` asks whether v is SET, which "" cannot express
        __SH_SET.add(n);
        return v;
    }
    /// `shEnvSet NAME VALUE` inside child command text: a no-op there (the
    /// value is already in the child's environment) that also records the
    /// value for the parent once the child exits (see shRun).
    static String shEnvChild(String n, String v) {
        __SH_SYNC.put(n, v);
        return "";
    }

    static String shAslice(List<String> a, long off, long len) {
        long start = off < 0 ? a.size() + off : off;
        if (start < 0) start = 0;
        long end = len < 0 ? a.size() : start + len;
        if (end > a.size()) end = a.size();
        if (end <= start) return "";
        return String.join(" ", a.subList((int) start, (int) end));
    }

    // `wc -w`: whitespace-delimited word count (runs of whitespace are ONE
    // separator; leading/trailing whitespace never counts). The transition
    // scan needs no allocation and is exact for every input.
    static long shWcWords(String s) {
        long n = 0;
        boolean in = false;
        for (int i = 0; i < s.length(); i++) {
            if (Character.isWhitespace(s.charAt(i))) { in = false; }
            else if (!in) { in = true; n++; }
        }
        return n;
    }

    static String shCutField(String s, String delim, int[] fields) {
        if (!s.contains(delim)) return s;
        String[] parts = s.split(java.util.regex.Pattern.quote(delim), -1);
        java.util.Arrays.sort(fields);
        StringBuilder out = new StringBuilder();
        boolean first = true;
        for (int f : fields) {
            if (f < 0 || f >= parts.length) continue;
            if (!first) out.append(delim);
            out.append(parts[f]);
            first = false;
        }
        return out.toString();
    }

    static String shRegSub(String s, String pat, String rep) {
        return shRegSubImpl(s, pat, rep, false);
    }
    static String shRegSubAll(String s, String pat, String rep) {
        return shRegSubImpl(s, pat, rep, true);
    }
    static String shRegSubImpl(String s, String pat, String rep, boolean global) {
        java.util.regex.Pattern p = java.util.regex.Pattern.compile(pat);
        java.util.regex.Matcher m = p.matcher(s);
        if (!m.find()) return s;
        StringBuilder out = new StringBuilder();
        int last = 0;
        int start = m.start();
        out.append(s, 0, start);
        do {
            out.append(shExpandSed(m, rep));
            last = m.end();
            if (!global) break;
        } while (m.find());
        out.append(s, last, s.length());
        return out.toString();
    }
    static String shExpandSed(java.util.regex.Matcher m, String rep) {
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < rep.length(); i++) {
            char c = rep.charAt(i);
            if (c == '&') { b.append(m.group()); continue; }
            if (c == '\\' && i + 1 < rep.length()) {
                char d = rep.charAt(++i);
                if (d >= '1' && d <= '9') {
                    int g = d - '0';
                    String v = g <= m.groupCount() ? m.group(g) : null;
                    b.append(v == null ? "" : v);
                } else { b.append(d); }
                continue;
            }
            b.append(c);
        }
        return b.toString();
    }


    static long shRegCount(String s, String pat) {
        java.util.regex.Matcher m = java.util.regex.Pattern.compile(pat).matcher(s);
        long n = 0;
        while (m.find()) n++;
        return n;
    }

    static String shTakeLines(String s, int n) {
        if (n <= 0) return "";
        String[] l = s.split("\\n", -1);
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < l.length && i < n; i++) { if (i > 0) b.append("\n"); b.append(l[i]); }
        return b.toString();
    }
    static String shTakeLinesEnd(String s, int n) {
        if (n <= 0) return "";
        String[] l = s.split("\\n", -1);
        StringBuilder b = new StringBuilder();
        for (int i = Math.max(0, l.length - n); i < l.length; i++) { if (i > Math.max(0, l.length - n)) b.append("\n"); b.append(l[i]); }
        return b.toString();
    }
    static String shTakeBytes(String s, int n) {
        return n <= 0 ? "" : s.substring(0, Math.min(n, s.length()));
    }
    static String shTakeBytesEnd(String s, int n) {
        return n <= 0 ? "" : s.substring(Math.max(0, s.length() - n));
    }

    // `tr SET1 SET2` (translate), `tr -d SET` (delete), `tr -s SET`
    // (squeeze). SET2 shorter than SET1 repeats its LAST char (bash); an
    // empty SET2 means "no translation" for -s.
    static String shTrTranslate(String s, String from, String to) {
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            int k = from.indexOf(c);
            if (k < 0) { b.append(c); continue; }
            b.append(to.isEmpty() ? c : to.charAt(Math.min(k, to.length() - 1)));
        }
        return b.toString();
    }
    static String shTrDelete(String s, String set) {
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            if (set.indexOf(s.charAt(i)) < 0) b.append(s.charAt(i));
        }
        return b.toString();
    }
    static String shTrSqueeze(String s, String set) {
        StringBuilder b = new StringBuilder();
        char prev = 0;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c == prev && set.indexOf(c) >= 0) continue;
            b.append(c);
            prev = c;
        }
        return b.toString();
    }
    // `xargs`-style trim: remove leading/trailing whitespace AND squeeze
    // internal whitespace runs to one space (the bare-xargs contract).
    static String shXargsTrim(String s) {
        StringBuilder b = new StringBuilder();
        boolean spaced = false, started = false;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (Character.isWhitespace(c)) { spaced = true; continue; }
            if (started && spaced) b.append(' ');
            b.append(c);
            started = true;
            spaced = false;
        }
        return b.toString();
    }
    // CutsetTrim: strip ALL leading/trailing chars present in the cutset
    // (side: "left"/"right" = one end only, else both).
    static String shCutsetTrim(String s, String cut, String side) {
        int a = 0, z = s.length();
        if (side == null || !side.equals("right")) {
            while (a < z && cut.indexOf(s.charAt(a)) >= 0) a++;
        }
        if (side == null || !side.equals("left")) {
            while (z > a && cut.indexOf(s.charAt(z - 1)) >= 0) z--;
        }
        return s.substring(a, z);
    }

}
