#!/usr/bin/env perl
use strict;
use warnings;


use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

say join(' ', grep { defined($_) && length($_) } split(/\s+/, __sh_str(((defined($ENV{MOUNTPOINT}) && length($ENV{MOUNTPOINT})) ? $ENV{MOUNTPOINT} : $ENV{NAME}))));  # line 4
$? = 0 << 8;

exit $? >> 8;
