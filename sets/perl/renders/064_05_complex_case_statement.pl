#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (($ARGV[0]) =~ m{^(?:[a-z].*)$}) {
    say join(' ', "Lowercase start");
} elsif (($ARGV[0]) =~ m{^(?:[A-Z].*)$}) {
    say join(' ', "Uppercase start");
} elsif (($ARGV[0]) =~ m{^(?:[0-9].*)$}) {
    say join(' ', "Number start");
} elsif (($ARGV[0]) =~ m{^(?:.)$}) {
    say join(' ', "Single character");
} elsif (($ARGV[0]) =~ m{^(?:.*)$}) {
    say join(' ', "Something else");
}
