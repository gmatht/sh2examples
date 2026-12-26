#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;
my $j;

for my $__loop_i ("1", "2", "3", "4", "5") {
    $i = $__loop_i;
    say join(' ', "Number: " . $i);
}
for my $__loop_i ("1", "2", "3") {
    $i = $__loop_i;
    $j = ($j + 1);
}
say join(' ', join(' ', split(' ', $j)));
{
    $i = "0";
    while (($i < 10)) {
        say join(' ', "Counter: " . $i);
        $i = ($i + 1);
    }
};
