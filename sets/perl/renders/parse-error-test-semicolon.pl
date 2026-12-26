#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $file;

if ((-f ($file))) {
    say join(' ', "exists");
}
