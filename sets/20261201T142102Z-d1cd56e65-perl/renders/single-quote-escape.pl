#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';



sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

print "it's works\n";  # line 2
$? = 0 << 8;
say "exit: " . __sh_str((($? >> 8)));  # line 4
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
