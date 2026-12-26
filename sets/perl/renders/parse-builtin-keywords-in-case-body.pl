#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (($ARGV[0]) =~ m{^(?:start)$}) {
    shift @ARGV;
} elsif (($ARGV[0]) =~ m{^(?:stop)$}) {
    # TODO(unsupported): set options
} elsif (($ARGV[0]) =~ m{^(?:check)$}) {
    say join(' ', "checking");
} elsif (($ARGV[0]) =~ m{^(?:.*)$}) {
    say join(' ', "unknown");
}
# 1 construct(s) lowered to TODO markers
