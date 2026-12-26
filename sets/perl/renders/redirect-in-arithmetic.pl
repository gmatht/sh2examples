#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my @arr;

(@arr = ("10", "20", "30"));
say join(' ', ($arr[1] > 2));
