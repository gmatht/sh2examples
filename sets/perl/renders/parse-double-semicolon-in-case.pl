#!/usr/bin/env perl
use strict;
use warnings;
my $dryrun;

if (($ARGV[0]) =~ m{^(?:--dryrun)$}) {
    $dryrun = "t";
    shift @ARGV;
} elsif (($ARGV[0]) =~ m{^(?:a)$}) {
    # TODO(unsupported): set options
} elsif (($ARGV[0]) =~ m{^(?:b)$}) {
    $dryrun = "t";
}
printf("parsed OK\n", );
# 1 construct(s) lowered to TODO markers
