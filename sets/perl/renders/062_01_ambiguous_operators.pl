#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $result;

say join(' ', "Testing ambiguous operators...");
$result = 512;
say join(' ', "2**3**2 = " . $result);
