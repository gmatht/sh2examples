#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;

$i = "0";
while (($i < 3)) {
    say join(' ', "i=" . $i);
    $i = ($i + 1);
}
