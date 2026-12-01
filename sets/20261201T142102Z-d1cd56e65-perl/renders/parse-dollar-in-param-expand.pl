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

$x = (__sh_str((($y // ''))) . "extra" // '');  # line 2
say $x;  # line 3
$? = 0 << 8;

exit $? >> 8;
