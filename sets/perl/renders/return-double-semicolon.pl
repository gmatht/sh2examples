#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (($ARGV[0]) =~ m{^(?:foo)$}) {
    return "0";
} elsif (($ARGV[0]) =~ m{^(?:bar)$}) {
    return;
} elsif (($ARGV[0]) =~ m{^(?:.*)$}) {
    say join(' ', "unknown");
}
