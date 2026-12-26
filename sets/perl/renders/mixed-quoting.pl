#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $x;
my $y;
my $z;

$x = $ENV{HOME} . "/file";
$y = "literal string";
$z = $x . " with " . "literal string" . " and " . $x . "ext";
say join(' ', $z);
printf("%s=[%s]\n", "y", "literal string");
printf("%s=[%s]\n", "x", $x);
