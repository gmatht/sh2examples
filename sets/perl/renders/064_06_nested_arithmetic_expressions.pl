#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;
my $j;

$i = 2;
$j = ($i++ + ++$i);
say join(' ', "i=" . $i . ", j=" . $j);
