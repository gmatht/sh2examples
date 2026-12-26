#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $needop;

if (($needop) =~ m{^(?:'')$}) {
    say join(' ', "empty");
} elsif (($needop) =~ m{^(?:.*)$}) {
}
