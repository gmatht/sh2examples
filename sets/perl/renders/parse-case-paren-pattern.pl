#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (($ARGV[0]) =~ m{^(?:start)$}) {
    say join(' ', "starting");
} elsif (($ARGV[0]) =~ m{^(?:stop)$}) {
    say join(' ', "stopping");
} elsif (($ARGV[0]) =~ m{^(?:.*)$}) {
    say join(' ', "unknown");
}
