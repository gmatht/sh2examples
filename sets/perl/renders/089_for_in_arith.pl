#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;
my $total;

$total = "0";
for my $__loop_i ("1", "2", "3", "4", "5") {
    $i = $__loop_i;
    $total = ($total + $i);
}
say join(' ', "total=" . $total);
