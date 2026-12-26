#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $r;
my $x;

(($r = "hello") || do {
    $x = (($? >> 8));
});
say join(' ', $r);
printf("%s=[%s]\n", "x", $x);
