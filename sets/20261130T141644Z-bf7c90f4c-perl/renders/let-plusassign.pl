#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $x;

$x = (int($x=5) // '');
$x = (int($x+=3) // '');
say join(' ', grep { defined($_) && length($_) } split(/\s+/, __sh_str($x)));  # line 4
$? = 0 << 8;

exit $? >> 8;
