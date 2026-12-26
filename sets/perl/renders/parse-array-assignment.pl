#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my @arr;

(@arr = ("one", "two", "three"));
say join(' ', $arr[1]);
