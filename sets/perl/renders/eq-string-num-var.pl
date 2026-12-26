#!/usr/bin/env perl
use strict;
use warnings;
my $i;

for my $__loop_i ("1", "2", "3") {
    $i = $__loop_i;
    ((!($i != "2")) && ((system("echo", "hit=" . $i)) == 0));
}
((((($? >> 8))) =~ m{^"0"$}) && ((system("echo", "status-zero")) == 0));
$? = 0;
((((($? >> 8))) =~ m{^"0"$}) && ((system("echo", "status-zero2")) == 0));
