#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $x;
my $y;
my $z;
my @array;
my @prefix;
my %matrix;

$matrix{"0,0"} = (($x + $y) * $z);
$matrix{"1,1"} = $array["\${index}"];
$matrix{"2,2"} = @prefix;
$matrix{"3,3"} = scalar(@array);
say join(' ', "Matrix assignments completed");
