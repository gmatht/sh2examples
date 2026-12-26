#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): redirect stmt
system("exec");
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "&3") or die;
    say join(' ', "test");
        open(STDOUT, ">&", $__sv1);
}
say join(' ', "exit: " . (($? >> 8)));
# 1 construct(s) lowered to TODO markers
