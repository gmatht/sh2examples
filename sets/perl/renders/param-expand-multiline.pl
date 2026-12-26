#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $foo;
my $x;

$x = ((($foo // "") ne "") ? $foo : "bar\nbaz");
say join(' ', $x);
