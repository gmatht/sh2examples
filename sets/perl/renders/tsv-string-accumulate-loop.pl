#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;
my $tsv;

$tsv = "";
for my $__loop_i ("1", "2", "3", "4", "5") {
    $i = $__loop_i;
    $tsv = $tsv . $i . ",";
}
say join(' ', $tsv);
