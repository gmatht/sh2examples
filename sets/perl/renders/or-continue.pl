#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;

for my $__loop_i ("1", "2", "3") {
    $i = $__loop_i;
    ((!($i != "2")) || do { next; 0 });
    say join(' ', $i);
}
