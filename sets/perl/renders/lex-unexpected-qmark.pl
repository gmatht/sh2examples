#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $var;

if ((($var) =~ m{^..*$})) {
    say join(' ', "has chars");
}
