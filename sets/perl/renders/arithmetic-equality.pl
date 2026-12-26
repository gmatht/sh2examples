#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $n;

$n = "5";
if (system("let", "\$n == 5")) {
    say join(' ', "equal");
}
printf("%s=[%s]\n", "n", $n);
