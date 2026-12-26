#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
sub g {
    {
            open(my $__sv2, ">&", \*STDERR) or die;
            open(STDERR, ">", "/dev/null") or die;
        say join(' ', "hi");
            open(STDERR, ">&", $__sv2);
    }
}
sub f {
    g();
}
f();
