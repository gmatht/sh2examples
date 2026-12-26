#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $ec;
my $label;
my $se;
my $so;
my $tmp_stderr;
my $tmp_stdout;

# TODO(unsupported): set options
sub capture {
    # TODO(unsupported): local
    shift;
    {
        $tmp_stdout = undef;
        $tmp_stderr = undef;
    };
    $tmp_stdout = qx{'mktemp' '/tmp/readonly_demo_stdout_XXXXXX'};
    $tmp_stderr = qx{'mktemp' '/tmp/readonly_demo_stderr_XXXXXX'};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(my $__sv2, ">&", \*STDERR) or die;
            open(STDOUT, ">", $tmp_stdout) or die;
            open(STDERR, ">", $tmp_stderr) or die;
        # TODO(unsupported): exec cmd
            open(STDOUT, ">&", $__sv1);
            open(STDERR, ">&", $__sv2);
    }
    # TODO(unsupported): local
    $so = undef;
    $so = qx{'cat' \$(\$tmp_stdout)};
    $se = undef;
    $se = qx{'cat' \$(\$tmp_stderr)};
    unlink "\$tmp_stdout", "\$tmp_stderr";
    say join(' ', "--- [" . $label . "] ---");
    say join(' ', "  cmd     : " . @ARGV);
    say join(' ', "  exitcode: " . $ec);
    if (($so != "")) {
        say join(' ', "  stdout  : " . $so);
    }
    if (($se != "")) {
        say join(' ', "  stderr  : " . $se);
    }
    say join(' ', "");
    return $ec;
}
say join(' ', "============================================================");
say join(' ', " SECTION 1: Basic readonly variable");
say join(' ', "============================================================");
capture("01-readonly-var", "bash", "-c", "\n        readonly MY_VAR=\"hello_world\"\n        echo \"MY_VAR=\${MY_VAR}\"\n        # Attempt to change it (will fail, but we capture)\n        MY_VAR=\"changed\" 2>/dev/null || echo \"Assignment denied: \$?\"\n        echo \"MY_VAR after attempted change=\${MY_VAR}\"\n    ");
say join(' ', "============================================================");
say join(' ', " SECTION 2: readonly -p  (print readonly variables)");
say join(' ', "============================================================");
capture("02-readonly-p", "bash", "-c", "\n        readonly FOO=alpha\n        readonly BAR=beta\n        readonly -p | head -5\n    ");
say join(' ', "============================================================");
say join(' ', " SECTION 3: readonly -f  (readonly functions)");
say join(' ', "============================================================");
capture("03-readonly-f", "bash", "-c", "\n        myfunc() { echo \"Hello from myfunc\"; }\n        readonly -f myfunc\n        myfunc\n        # Attempt to unset the function (will fail)\n        unset -f myfunc 2>/dev/null || echo \"unset -f denied\"\n        # Verify function still exists\n        myfunc\n    ");
say join(' ', "============================================================");
say join(' ', " SECTION 4: readonly -a  (indexed array)");
say join(' ', "============================================================");
capture("04-readonly-a", "bash", "-c", "\n        declare -a MY_ARR=(zero one two)\n        readonly -a MY_ARR\n        echo \"MY_ARR[0]=\${MY_ARR[0]}\"\n        echo \"MY_ARR[1]=\${MY_ARR[1]}\"\n        # Attempt to change an element (will fail)\n        MY_ARR[0]=ZERO 2>/dev/null || echo \"Array assignment denied\"\n        echo \"MY_ARR[0] after attempt=\${MY_ARR[0]}\"\n    ");
say join(' ', "============================================================");
say join(' ', " SECTION 5: readonly -A  (associative array)");
say join(' ', "============================================================");
capture("05-readonly-A", "bash", "-c", "\n        declare -A MY_ASSOC=([key1]=val1 [key2]=val2)\n        readonly -A MY_ASSOC\n        echo \"MY_ASSOC[key1]=\${MY_ASSOC[key1]}\"\n        echo \"MY_ASSOC[key2]=\${MY_ASSOC[key2]}\"\n        # Attempt to change (will fail)\n        MY_ASSOC[key1]=CHANGED 2>/dev/null || echo \"Assoc assignment denied\"\n        echo \"MY_ASSOC[key1] after attempt=\${MY_ASSOC[key1]}\"\n    ");
say join(' ', "============================================================");
say join(' ', " SECTION 6: readonly --  (no more options)");
say join(' ', "============================================================");
capture("06a-readonly-dash-ok", "bash", "-c", "\n        readonly -- MYVAR=hello\n        echo \"MYVAR=\${MYVAR}\"\n        # Confirm it is indeed readonly\n        MYVAR=world 2>/dev/null || echo \"Assignment denied (expected)\"\n    ");
capture("06b-readonly-dash-invalid", "bash", "-c", "\n        readonly -- -notvalid 2>&1 || true\n    ");
say join(' ', "============================================================");
say join(' ', " SECTION 7: Invalid variable name (error case)");
say join(' ', "============================================================");
capture("07-invalid-name", "bash", "-c", "\n        readonly 123invalid 2>&1 || true\n    ");
say join(' ', "============================================================");
say join(' ', " SECTION 8: readonly -f -p  (list readonly functions)");
say join(' ', "============================================================");
capture("08-readonly-f-p", "bash", "-c", "\n        f1() { :; }\n        f2() { :; }\n        readonly -f f1 f2\n        readonly -f -p | head -5\n    ");
say join(' ', "");
say join(' ', "All readonly demo sections completed.");
exit "0";
# 4 construct(s) lowered to TODO markers
