#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;
my $j;

$j = "1";
for my $__loop_i ("1", "2", "3", "4", "5") {
    $i = $__loop_i;
    $j = ($j*$i);
}
say join(' ', join(' ', split(' ', $j)));
