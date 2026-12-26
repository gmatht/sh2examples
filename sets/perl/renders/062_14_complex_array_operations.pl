#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $array;
my @array;

say join(' ', "Testing complex array operations...");
(push @array, "item4");
say join(' ', "Array: " . join(' ', @array));
say join(' ', "Length: " . join(' ', scalar(@array)));
say join(' ', "First item: " . $array[0]);
