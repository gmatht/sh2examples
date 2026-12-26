#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $hex_val;

say join(' ', "0x1234");
$hex_val = 255;
say join(' ', "hex_val: " . $hex_val);
say join(' ', "done: " . (($? >> 8)));
