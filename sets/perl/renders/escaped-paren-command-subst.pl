#!/usr/bin/env perl
use strict;
use warnings;
my $x;

$x = qx{'grep' 'foo\\\\(bar' '/dev/null'};
printf("%s=[%s]\n", "x", $x);
