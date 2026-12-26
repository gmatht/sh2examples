#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;

$i = "0";
while (($i < 10)) {
    printf("%s", $i);
    $i = ($i + 1);
}
say join(' ', "");
