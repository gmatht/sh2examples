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
        say join(' ', "one");
            open(STDOUT, ">&", $__sv1);
    }
    # TODO(unsupported): capture body stmt
    $__ps_tmp1 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp1) or die;
        say join(' ', "two");
            open(STDOUT, ">&", $__sv1);
    }
    system("diff", $__ps_tmp0, $__ps_tmp1);
};
say join(' ', "exit: " . (($? >> 8)));
# 2 construct(s) lowered to TODO markers
