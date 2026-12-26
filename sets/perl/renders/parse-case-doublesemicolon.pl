#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (($ARGV[0]) =~ m{^(?:-h|--help)$}) {
    system("usage");
    exit "0";
} elsif (($ARGV[0]) =~ m{^(?:--version)$}) {
    say join(' ', $ENV{VERSION});
    exit "0";
}
