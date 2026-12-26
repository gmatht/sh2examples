#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my @arr;

(@arr = ("a", "b", "c"));
say join(' ', $arr[1]);
