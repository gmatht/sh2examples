#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;
my $j;

$i = "0";
$i = ($i+1);
$j = ($j+1);
say join(' ', join(' ', split(' ', $i)), join(' ', split(' ', $j)));
