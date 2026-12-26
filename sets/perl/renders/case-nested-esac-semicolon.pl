#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (($ARGV[0]) =~ m{^(?:a)$}) {
    if (($ARGV[1]) =~ m{^(?:x)$}) {
        say join(' ', "x");
    }
} elsif (($ARGV[0]) =~ m{^(?:b)$}) {
    say join(' ', "b");
}
