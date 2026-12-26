#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $val;

sub upper {
    $val = undef;
    # TODO(unsupported): capture body stmt
    $val = qx{};
    say join(' ', $val);
}
upper("hello");
upper("world");
# 1 construct(s) lowered to TODO markers
