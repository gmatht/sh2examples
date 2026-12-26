#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $result;
my $x;
my $y;

sub complex_func {
    # TODO(unsupported): local
    # TODO(unsupported): local
    # TODO(unsupported): local
    say join(' ', "Sum: " . $result);
    say join(' ', "Args: " . $x . " " . $y);
}
complex_func("3", "7");
complex_func("10", "20");
# 3 construct(s) lowered to TODO markers
