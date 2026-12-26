#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (((($? >> 8))) =~ m{^(?:0)$}) {
    say join(' ', (1 + 2));
} elsif (((($? >> 8))) =~ m{^(?:.*)$}) {
    say join(' ', "other");
}
