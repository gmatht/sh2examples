#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $x;

$x = (42 // '');  # line 4
say "The answer is " . __sh_str(($x));  # line 5
$? = 0 << 8;

exit $? >> 8;
