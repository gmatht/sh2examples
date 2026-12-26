#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;

say join(' ', "Hello, World!");
if ((-f ("test.txt"))) {
    say join(' ', "File exists");
}
for my $__loop_i ("1", "2", "3", "4", "5") {
    $i = $__loop_i;
    say join(' ', join(' ', split(' ', $i)));
}
