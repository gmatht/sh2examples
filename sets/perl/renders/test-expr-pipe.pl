#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $release;

if ((($release) eq ("~bullseye|bookworm|jammy"))) {
    say join(' ', "match");
}
