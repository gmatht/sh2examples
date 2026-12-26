#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $__ps_tmp0;
my $__ps_tmp1;
my $__ps_tmp2;
my $__ps_tmp5;
my $__ps_tmp6;
my $lines;
my @lines;

# TODO(unsupported): set options
say join(' ', "== Here-string with grep -o ==");
# TODO(unsupported): call grepMatches
0;
say join(' ', "== Process substitution with comm ==");
{
    # TODO(unsupported): capture body stmt
    $__ps_tmp0 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp0) or die;
        printf("a\nb\n", );
            open(STDOUT, ">&", $__sv1);
    }
    # TODO(unsupported): capture body stmt
    $__ps_tmp1 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp1) or die;
        printf("b\nc\n", );
            open(STDOUT, ">&", $__sv1);
    }
    system("comm", "-12", $__ps_tmp0, $__ps_tmp1);
};
say join(' ', "== readarray/mapfile ==");
{
    # TODO(unsupported): capture body stmt
    $__ps_tmp2 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp2) or die;
        printf("x\ny\n", );
            open(STDOUT, ">&", $__sv1);
    }
    {
            open(my $__sv0, "<&", \*STDIN) or die;
            open(STDIN, "<", $__ps_tmp2) or die;
        system("mapfile", "-t", "lines");
            open(STDIN, "<&", $__sv0);
    }
};
printf("%s ", @lines);
say "";
say join(' ', "== More process substitution examples ==");
# TODO(unsupported): redirect specs
# TODO(unsupported): redirect specs
(do {
    # TODO(unsupported): call and
    0;
} || ((system("echo", "Files differ")) == 0));
{
    # TODO(unsupported): capture body stmt
    $__ps_tmp5 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp5) or die;
        print join(' ', "name1\\nname2");
        print "\n";
            open(STDOUT, ">&", $__sv1);
    }
    # TODO(unsupported): capture body stmt
    $__ps_tmp6 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp6) or die;
        print join(' ', "value1\\nvalue2");
        print "\n";
            open(STDOUT, ">&", $__sv1);
    }
    system("paste", $__ps_tmp5, $__ps_tmp6);
};
# 11 construct(s) lowered to TODO markers
