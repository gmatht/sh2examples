#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (($ARGV[0]) =~ m{^(?:0)$}) {
    say join(' ', "zero");
} elsif (($ARGV[0]) =~ m{^(?:.*)$}) {
    say join(' ', "default");
}
