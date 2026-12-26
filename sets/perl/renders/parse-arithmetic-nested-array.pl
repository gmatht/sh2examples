#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $arr;
my $j;
my @arr;

$j = "0";
(@arr = ("a", "b", "c"));
$j = int(($j+(100/scalar(@arr))));
say join(' ', $j);
printf("%s=[%s]\n", "arr", ((($arr // "") ne "") ? $arr : ""));
