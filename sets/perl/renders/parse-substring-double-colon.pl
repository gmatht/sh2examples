#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $x;

$x = "hello world";
say join(' ', join(' ', substr($x, "0", "-2")));
say join(' ', join(' ', substr($x, " -3")));
