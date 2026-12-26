#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $count;

$count = "3";
while ((!($count == 0))) {
    say join(' ', "count=" . $count);
    $count = ($count - 1);
}
