#!/usr/bin/env perl
use strict;
use warnings;
my $x;

if (($x) =~ m{^(?:a)$}) {
} elsif (($x) =~ m{^(?:.*)$}) {
}
printf("parsed OK\n", );
