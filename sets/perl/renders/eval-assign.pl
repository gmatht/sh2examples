#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $x;
my $y;

$x = (5 // '');  # line 3
$y = (__sh_str(($x)) . "+1" // '');  # line 4
say "y=" . __sh_str(($y));  # line 5
$? = 0 << 8;

exit $? >> 8;
