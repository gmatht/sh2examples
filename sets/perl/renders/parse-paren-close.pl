#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $a;
my $b;
my $c;

$a = 9;
$b = 4;
$c = ($a + $b);
printf("a=[%s]\n", $a);
printf("b=[%s]\n", $b);
printf("c=[%s]\n", $c);
say join(' ', (($a + $b) + $c));
