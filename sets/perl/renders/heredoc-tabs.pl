#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
{
        open(my $__sv0, "<&", \*STDIN) or die;
        my $__hs = "hello world\n";
        open(STDIN, "<", \$__hs) or die;
    system("cat");
        open(STDIN, "<&", $__sv0);
}
say join(' ', "exit: " . (($? >> 8)));
