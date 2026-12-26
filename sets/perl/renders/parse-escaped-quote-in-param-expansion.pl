#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $val;

$val = do { my $__t = $val; $__t =~ s{^\"}//; $__t };
$val = do { my $__t = $val; $__t =~ s{\"$}//; $__t };
say join(' ', $val);
