#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "Testing simple case patterns...");
if (($ARGV[0]) =~ m{^(?:"test")$}) {
    say join(' ', "Matched test");
} elsif (($ARGV[0]) =~ m{^(?:.*)$}) {
    say join(' ', "Default case");
}
