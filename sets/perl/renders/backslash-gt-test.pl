#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $a;
my $b;

$a = "5";
$b = "10";
if (("5\"\\>\"10")) {
    say join(' ', "a > b");
}
printf("%s=[%s]\n", "a", "5");
printf("%s=[%s]\n", "b", "10");
