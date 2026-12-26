#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $var;

# TODO(unsupported): capture body stmt
if ((qx{}) =~ m{^(?:.*[0-9].*)$}) {
    if ((lc($var)) =~ m{^(?:.*pattern.*)$}) {
        say join(' ', "Double nested pattern");
    } elsif ((lc($var)) =~ m{^(?:.*)$}) {
        say join(' ', "Single nested pattern");
    }
} elsif ((qx{}) =~ m{^(?:.*)$}) {
    say join(' ', "No numbers");
}
# 1 construct(s) lowered to TODO markers
