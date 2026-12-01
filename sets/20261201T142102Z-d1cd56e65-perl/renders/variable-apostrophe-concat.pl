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

$x = ("hello" // '');  # line 3
$y = (("hello") . "world" // '');
say join(' ', grep { defined($_) && length($_) } split(/\s+/, __sh_str($y)));  # line 5
$? = 0 << 8;
print("x=[hello]\n");
$? = 0 << 8;

exit $? >> 8;
