#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $result;

$result = qx{'grep' 'pattern' 'file.txt'};
say join(' ', "exit: " . (($? >> 8)));
