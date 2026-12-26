#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;

if (($i) =~ m{^(?:.*'
'.*|.*'&'.*|.*'\'.*|.*'\|'.*)$}) {
    say join(' ', "match");
}
