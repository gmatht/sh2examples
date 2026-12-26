#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
sub show_help {
    {
            open(my $__sv0, "<&", \*STDIN) or die;
            my $__hs = "Usage: script [options]\n";
            open(STDIN, "<", \$__hs) or die;
        system("cat");
            open(STDIN, "<&", $__sv0);
    }
}
show_help();
say join(' ', "exit: " . (($? >> 8)));
