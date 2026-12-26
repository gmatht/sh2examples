#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;

say join(' ', "1", "2", "3", "4", "5");
say join(' ', "file.txt", "file.bak");
for my $__loop_i ("1", "2", "3") {
    $i = $__loop_i;
    say join(' ', $i);
}
