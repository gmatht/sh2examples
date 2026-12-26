#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $dev;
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
    $tmp_stdout = qx{'mktemp' '/tmp/tty_demo_stdout_XXXXXX'};
    $tmp_stderr = qx{'mktemp' '/tmp/tty_demo_stderr_XXXXXX'};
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
    } else {
        say join(' ', "  stdout  : (empty)");
    }
    if (($se != "")) {
        say join(' ', "  stderr  : " . $se);
    }
    say join(' ', "");
    return $ec;
}
$ENV{TTY_DEV} = "";
for my $__loop_dev ("/dev/pts/2", "/dev/pts/3", "/dev/pts/4") {
    $dev = $__loop_dev;
    if ((-r ($dev))) {
        $ENV{TTY_DEV} = $dev;
        last;
    }
}
if ((!($ENV{TTY_DEV} != ""))) {
    for my $__loop_dev ("\x{1}SH2GLOB\x{1}/dev/pts/*") {
        $dev = $__loop_dev;
        if ((-r ($dev))) {
            $ENV{TTY_DEV} = $dev;
            last;
        }
    }
}
say join(' ', "Using terminal device: " . ((($ENV{TTY_DEV} // "") ne "") ? $ENV{TTY_DEV} : "NONE"));
say join(' ', "");
say join(' ', "============================================================");
say join(' ', " SECTION 1: tty (default) — with a real terminal");
say join(' ', "============================================================");
if (($ENV{TTY_DEV} != "")) {
    {
            open(my $__sv0, "<&", \*STDIN) or die;
            open(STDIN, "<", $ENV{TTY_DEV}) or die;
        capture("01-default-terminal", "tty");
            open(STDIN, "<&", $__sv0);
    }
} else {
    say join(' ', "  (skipped — no terminal device available)");
    say join(' ', "");
}
say join(' ', "============================================================");
say join(' ', " SECTION 2: tty (default) — stdin from /dev/null");
say join(' ', "============================================================");
{
        open(my $__sv0, "<&", \*STDIN) or die;
        open(STDIN, "<", "/dev/null") or die;
    capture("02-not-a-tty", "tty");
        open(STDIN, "<&", $__sv0);
}
say join(' ', "============================================================");
say join(' ', " SECTION 3: tty (default) — piped input");
say join(' ', "============================================================");
capture("03-pipe-notty", "bash", "-c", "echo \"dummy\" | tty");
say join(' ', "============================================================");
say join(' ', " SECTION 4: tty -s — with a real terminal (silent)");
say join(' ', "============================================================");
if (($ENV{TTY_DEV} != "")) {
    {
            open(my $__sv0, "<&", \*STDIN) or die;
            open(STDIN, "<", $ENV{TTY_DEV}) or die;
        capture("04-silent-terminal", "tty", "-s");
            open(STDIN, "<&", $__sv0);
    }
} else {
    say join(' ', "  (skipped — no terminal device available)");
    say join(' ', "");
}
say join(' ', "============================================================");
say join(' ', " SECTION 5: tty -s — stdin from /dev/null (silent, not a tty)");
say join(' ', "============================================================");
{
        open(my $__sv0, "<&", \*STDIN) or die;
        open(STDIN, "<", "/dev/null") or die;
    capture("05-silent-notty", "tty", "-s");
        open(STDIN, "<&", $__sv0);
}
say join(' ', "============================================================");
say join(' ', " SECTION 6: tty -s — piped input (silent, not a tty)");
say join(' ', "============================================================");
capture("06-silent-pipe", "bash", "-c", "echo \"dummy\" | tty -s");
say join(' ', "============================================================");
say join(' ', " SECTION 7: tty --silent — long form, with a real terminal");
say join(' ', "============================================================");
if (($ENV{TTY_DEV} != "")) {
    {
            open(my $__sv0, "<&", \*STDIN) or die;
            open(STDIN, "<", $ENV{TTY_DEV}) or die;
        capture("07-long-silent", "tty", "--silent");
            open(STDIN, "<&", $__sv0);
    }
} else {
    say join(' ', "  (skipped — no terminal device available)");
    say join(' ', "");
}
say join(' ', "============================================================");
say join(' ', " SECTION 8: tty --quiet — long form, with a real terminal");
say join(' ', "============================================================");
if (($ENV{TTY_DEV} != "")) {
    {
            open(my $__sv0, "<&", \*STDIN) or die;
            open(STDIN, "<", $ENV{TTY_DEV}) or die;
        capture("08-long-quiet", "tty", "--quiet");
            open(STDIN, "<&", $__sv0);
    }
} else {
    say join(' ', "  (skipped — no terminal device available)");
    say join(' ', "");
}
say join(' ', "============================================================");
say join(' ', " SECTION 9: tty --silent — stdin from /dev/null (not a tty)");
say join(' ', "============================================================");
{
        open(my $__sv0, "<&", \*STDIN) or die;
        open(STDIN, "<", "/dev/null") or die;
    capture("09-long-silent-notty", "tty", "--silent");
        open(STDIN, "<&", $__sv0);
}
say join(' ', "============================================================");
say join(' ', " SECTION 10: tty --quiet — stdin from /dev/null (not a tty)");
say join(' ', "============================================================");
{
        open(my $__sv0, "<&", \*STDIN) or die;
        open(STDIN, "<", "/dev/null") or die;
    capture("10-long-quiet-notty", "tty", "--quiet");
        open(STDIN, "<&", $__sv0);
}
say join(' ', "============================================================");
say join(' ', " SECTION 11: tty (default) — inheriting stdin from the script");
say join(' ', "============================================================");
capture("11-inherited", "tty");
say join(' ', "============================================================");
say join(' ', " SECTION 12: tty -s — inheriting stdin from the script");
say join(' ', "============================================================");
capture("12-inherited-silent", "tty", "-s");
say join(' ', "============================================================");
say join(' ', " SECTION 13: tty -s -s — repeated silent flag");
say join(' ', "============================================================");
if (($ENV{TTY_DEV} != "")) {
    {
            open(my $__sv0, "<&", \*STDIN) or die;
            open(STDIN, "<", $ENV{TTY_DEV}) or die;
        capture("13-double-silent", "tty", "-s", "-s");
            open(STDIN, "<&", $__sv0);
    }
} else {
    say join(' ', "  (skipped — no terminal device available)");
    say join(' ', "");
}
say join(' ', "");
say join(' ', "All tty demo sections completed.");
# 4 construct(s) lowered to TODO markers
