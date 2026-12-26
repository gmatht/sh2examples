#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $never_set;
my $never_set2;

if ((($never_set) eq (""))) {
    say join(' ', "unset-is-empty");
} else {
    say join(' ', "unset-not-empty");
}
if ((!($never_set2 != ""))) {
    say join(' ', "zero-len");
}
