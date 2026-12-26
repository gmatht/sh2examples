#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $__ps_tmp0;
my $__ps_tmp1;

{
    # TODO(unsupported): capture body stmt
    $__ps_tmp0 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp0) or die;
        system("sort", "file1.txt");
            open(STDOUT, ">&", $__sv1);
    }
    # TODO(unsupported): capture body stmt
    $__ps_tmp1 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp1) or die;
        system("sort", "file2.txt");
            open(STDOUT, ">&", $__sv1);
    }
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(my $__sv2, ">&", \*STDERR) or die;
            open(STDOUT, ">", "comparison.txt") or die;
            open(STDERR, ">", "&1") or die;
        system("diff", $__ps_tmp0, $__ps_tmp1);
            open(STDOUT, ">&", $__sv1);
            open(STDERR, ">&", $__sv2);
    }
};
say join(' ', "exit: " . (($? >> 8)));
# 2 construct(s) lowered to TODO markers
