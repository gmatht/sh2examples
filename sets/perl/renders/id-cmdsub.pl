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
    $tmp_stdout = qx{'mktemp' '/tmp/id_demo_stdout_XXXXXX'};
    $tmp_stderr = qx{'mktemp' '/tmp/id_demo_stderr_XXXXXX'};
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
say join(' ', " SECTION 1: 'id' (default — current process)");
say join(' ', "============================================================");
capture("01-default", "id");
say join(' ', "============================================================");
say join(' ', " SECTION 2: id -u  (effective user ID, numeric)");
say join(' ', "============================================================");
capture("02-u", "id", "-u");
say join(' ', "============================================================");
say join(' ', " SECTION 3: id -g  (effective group ID, numeric)");
say join(' ', "============================================================");
capture("03-g", "id", "-g");
say join(' ', "============================================================");
say join(' ', " SECTION 4: id -G  (all group IDs, numeric)");
say join(' ', "============================================================");
capture("04-G", "id", "-G");
say join(' ', "============================================================");
say join(' ', " SECTION 5: id -un  (effective user name)");
say join(' ', "============================================================");
capture("05-un", "id", "-un");
say join(' ', "============================================================");
say join(' ', " SECTION 6: id -gn  (effective group name)");
say join(' ', "============================================================");
capture("06-gn", "id", "-gn");
say join(' ', "============================================================");
say join(' ', " SECTION 7: id -Gn  (all group names)");
say join(' ', "============================================================");
capture("07-Gn", "id", "-Gn");
say join(' ', "============================================================");
say join(' ', " SECTION 8: id -ru  (real user ID, numeric)");
say join(' ', "============================================================");
capture("08-ru", "id", "-ru");
say join(' ', "============================================================");
say join(' ', " SECTION 9: id -rg  (real group ID, numeric)");
say join(' ', "============================================================");
capture("09-rg", "id", "-rg");
say join(' ', "============================================================");
say join(' ', " SECTION 10: id -rG  (real group IDs, numeric)");
say join(' ', "============================================================");
capture("10-rG", "id", "-rG");
say join(' ', "============================================================");
say join(' ', " SECTION 11: id -run  (real user name)");
say join(' ', "============================================================");
capture("11-run", "id", "-run");
say join(' ', "============================================================");
say join(' ', " SECTION 12: id -rgn  (real group name)");
say join(' ', "============================================================");
capture("12-rgn", "id", "-rgn");
say join(' ', "============================================================");
say join(' ', " SECTION 13: id -rGn  (real group names)");
say join(' ', "============================================================");
capture("13-rGn", "id", "-rGn");
say join(' ', "============================================================");
say join(' ', " SECTION 14: id -u -n  (separate options, equivalent to -un)");
say join(' ', "============================================================");
capture("14-u-n", "id", "-u", "-n");
say join(' ', "============================================================");
say join(' ', " SECTION 15: id -r -u  (separate options, equivalent to -ru)");
say join(' ', "============================================================");
capture("15-r-u", "id", "-r", "-u");
say join(' ', "============================================================");
say join(' ', " SECTION 16: id -G -z  (group IDs delimited by NUL)");
say join(' ', "============================================================");
capture("16-Gz", "bash", "-c", "id -G -z | cat -v");
say join(' ', "============================================================");
say join(' ', " SECTION 17: id -Gn -z  (group names delimited by NUL)");
say join(' ', "============================================================");
capture("17-Gnz", "bash", "-c", "id -Gn -z | cat -v");
say join(' ', "============================================================");
say join(' ', " SECTION 18: id -un -z  (user name with NUL terminator)");
say join(' ', "============================================================");
capture("18-unz", "bash", "-c", "id -un -z | cat -v");
say join(' ', "============================================================");
say join(' ', " SECTION 19: id -Z  (security context — may not be available)");
say join(' ', "============================================================");
capture("19-Z", "id", "-Z");
say join(' ', "============================================================");
say join(' ', " SECTION 20: id root  (default output for user 'root')");
say join(' ', "============================================================");
capture("20-root", "id", "root");
say join(' ', "============================================================");
say join(' ', " SECTION 21: id -u root  (numeric UID of root)");
say join(' ', "============================================================");
capture("21-u-root", "id", "-u", "root");
say join(' ', "============================================================");
say join(' ', " SECTION 22: id -g root  (numeric GID of root)");
say join(' ', "============================================================");
capture("22-g-root", "id", "-g", "root");
say join(' ', "============================================================");
say join(' ', " SECTION 23: id -G root  (all group IDs of root, numeric)");
say join(' ', "============================================================");
capture("23-G-root", "id", "-G", "root");
say join(' ', "============================================================");
say join(' ', " SECTION 24: id -un root  (user name of root)");
say join(' ', "============================================================");
capture("24-un-root", "id", "-un", "root");
say join(' ', "============================================================");
say join(' ', " SECTION 25: id -ru root  (real user ID of root, numeric)");
say join(' ', "============================================================");
capture("25-ru-root", "id", "-ru", "root");
say join(' ', "============================================================");
say join(' ', " SECTION 26: id -a  (compatibility flag — same as default)");
say join(' ', "============================================================");
capture("26-a", "id", "-a");
say join(' ', "");
say join(' ', "All id demo sections completed.");
exit "0";
# 4 construct(s) lowered to TODO markers
