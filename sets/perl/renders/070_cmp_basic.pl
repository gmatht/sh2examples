#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $__ps_tmp0;
my $__ps_tmp1;
my $__ps_tmp2;
my $__ps_tmp3;

{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "/tmp/cmp_a.txt") or die;
    say join(' ', "abcdefghij");
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "/tmp/cmp_same.txt") or die;
    say join(' ', "abcdefghij");
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "/tmp/cmp_diff.txt") or die;
    say join(' ', "abcdeZghij");
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "/tmp/cmp_diff2.txt") or die;
    say join(' ', "xyzdefghij");
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "/tmp/cmp_short.txt") or die;
    say join(' ', "abc");
        open(STDOUT, ">&", $__sv1);
}
open my $__fh, '>>', "\"/tmp/cmp_empty.txt\"";
close $__fh;
system("cmp", "/tmp/cmp_a.txt", "/tmp/cmp_same.txt");
say join(' ', "exit: " . (($? >> 8)));
system("cmp", "/tmp/cmp_a.txt", "/tmp/cmp_diff.txt");
say join(' ', "exit: " . (($? >> 8)));
system("cmp", "/tmp/cmp_a.txt", "/tmp/cmp_empty.txt");
say join(' ', "exit: " . (($? >> 8)));
system("cmp", "/tmp/cmp_empty.txt", "/tmp/cmp_empty.txt");
say join(' ', "exit: " . (($? >> 8)));
system("cmp", "-s", "/tmp/cmp_a.txt", "/tmp/cmp_diff.txt");
say join(' ', "-s exit: " . (($? >> 8)));
system("cmp", "-s", "/tmp/cmp_a.txt", "/tmp/cmp_same.txt");
say join(' ', "-s same exit: " . (($? >> 8)));
system("cmp", "-l", "/tmp/cmp_a.txt", "/tmp/cmp_diff.txt");
say join(' ', "-l exit: " . (($? >> 8)));
system("cmp", "-b", "/tmp/cmp_a.txt", "/tmp/cmp_diff.txt");
say join(' ', "-b exit: " . (($? >> 8)));
system("cmp", "-n", "5", "/tmp/cmp_a.txt", "/tmp/cmp_diff.txt");
say join(' ', "-n 5 exit: " . (($? >> 8)));
system("cmp", "-n", "10", "/tmp/cmp_a.txt", "/tmp/cmp_diff.txt");
say join(' ', "-n 10 exit: " . (($? >> 8)));
system("cmp", "-n", "10", "/tmp/cmp_a.txt", "/tmp/cmp_short.txt");
say join(' ', "-n 10 short exit: " . (($? >> 8)));
system("cmp", "-i", "6", "/tmp/cmp_a.txt", "/tmp/cmp_diff.txt");
say join(' ', "-i 6 exit: " . (($? >> 8)));
system("cmp", "-i", "3", "/tmp/cmp_a.txt", "/tmp/cmp_diff.txt");
say join(' ', "-i 3 exit: " . (($? >> 8)));
system("cmp", "-i", "0:6", "/tmp/cmp_a.txt", "/tmp/cmp_diff.txt");
say join(' ', "-i 0:6 exit: " . (($? >> 8)));
system("cmp", "-i", "5:0", "/tmp/cmp_a.txt", "/tmp/cmp_diff2.txt");
say join(' ', "-i 5:0 exit: " . (($? >> 8)));
{
    # TODO(unsupported): capture body stmt
    $__ps_tmp0 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp0) or die;
        say join(' ', "a");
            open(STDOUT, ">&", $__sv1);
    }
    # TODO(unsupported): capture body stmt
    $__ps_tmp1 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp1) or die;
        say join(' ', "a");
            open(STDOUT, ">&", $__sv1);
    }
    system("cmp", "-s", $__ps_tmp0, $__ps_tmp1);
};
say join(' ', "aa -s exit: " . (($? >> 8)));
{
    # TODO(unsupported): capture body stmt
    $__ps_tmp2 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp2) or die;
        say join(' ', "b");
            open(STDOUT, ">&", $__sv1);
    }
    # TODO(unsupported): capture body stmt
    $__ps_tmp3 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp3) or die;
        say join(' ', "c");
            open(STDOUT, ">&", $__sv1);
    }
    system("cmp", "-s", $__ps_tmp2, $__ps_tmp3);
};
say join(' ', "bc -s exit: " . (($? >> 8)));
unlink "\"/tmp/cmp_a.txt\"", "\"/tmp/cmp_same.txt\"", "\"/tmp/cmp_diff.txt\"", "\"/tmp/cmp_diff2.txt\"", "\"/tmp/cmp_short.txt\"", "\"/tmp/cmp_empty.txt\"";
# 4 construct(s) lowered to TODO markers
