#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $file;

if (((-f ($file)) && (-r ($file)))) {
    say join(' ', "readable");
}
