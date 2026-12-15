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

$x = (((__sh_str(($y // '')) =~ s{^.*? }{}r)) // '');  # line 3
say $x;  # line 4
$? = 0 << 8;

exit $? >> 8;
