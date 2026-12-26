#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $x;
my $y;

$x = "hello";
$y = "hello" . "world";
say join(' ', join(' ', split(' ', $y)));
printf("%s=[%s]\n", "x", "hello");
