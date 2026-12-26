#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $x;
my $y;

$x = do { my $__t = $y; $__t =~ s{^.* }//; $__t };
say join(' ', $x);
