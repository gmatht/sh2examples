#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $__ps_tmp0;

{
    # TODO(unsupported): capture body stmt
    $__ps_tmp0 = qx{};
    {
            open(my $__sv1, ">&", \*STDOUT) or die;
            open(STDOUT, ">", $__ps_tmp0) or die;
        while (1) {
            $? = 0;
            say join(' ', ".");
            system("sleep", "1");
        }
            open(STDOUT, ">&", $__sv1);
    }
    system("head", $__ps_tmp0);
};
say join(' ', "exit: " . (($? >> 8)));
# 1 construct(s) lowered to TODO markers
