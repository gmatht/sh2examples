#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $a;
my $b;
my $i;
my $temp;

say join(' ', "=== Fibonacci Sequence (first 20 numbers) ===");
$a = "0";
$b = "1";
say join(' ', "Fibonacci numbers:");
print join(' ', $a . " " . $b . " ");
for my $__loop_i ("3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20") {
    $i = $__loop_i;
    $temp = ($a + $b);
    print join(' ', $temp . " ");
    $a = $b;
    $b = $temp;
}
say join(' ', "");
say join(' ', "Done!");
