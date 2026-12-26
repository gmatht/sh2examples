#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;
my @arr;

(@arr = ("10", "20", "30"));
$i = "1";
say join(' ', ($arr[$i] * 2));
say join(' ', ($arr[0] + $arr[2]));
say join(' ', (($arr[1] + $arr[2]) & 50));
