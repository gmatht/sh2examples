#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $d;
my $matched;

# TODO(unsupported): pipeline stmt
# TODO(unsupported): pipeline stmt
# TODO(unsupported): pipeline stmt
$d = qx{'mktemp' '-d'};
(((system("cd", $d)) == 0) || ((system("exit", "1")) == 0));
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "temp_file1.txt") or die;
    say join(' ', "pattern in file1");
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "temp_file2.txt") or die;
    say join(' ', "no pattern in file2");
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "temp_file3.txt") or die;
    say join(' ', "pattern in file3");
        open(STDOUT, ">&", $__sv1);
}
say join(' ', "Recursive search results:");
system("grep", "-r", "pattern", ".", "\x{1}SH2GLOB\x{1}--include=*.txt");
say join(' ', "Result", "2...");
qx{'grep' '-l' 'pattern' 'SH2GLOB*.txt' | 'sort'};
say join(' ', "Result", "3...");
system("grep", "-L", "pattern", "\x{1}SH2GLOB\x{1}*.txt");
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
# TODO(unsupported): capture body stmt
$matched = qx{};
say join(' ', "  grep_exit: " . (($? >> 8)));
say join(' ', "  match_count: " . $matched);
# 5 construct(s) lowered to TODO markers
