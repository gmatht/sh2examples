#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
$ENV{A} = do { my $__t = $ENV{B}; $__t =~ s{\..*?$}//; $__t };
$ENV{C} = do { my $__t = $ENV{D}; $__t =~ s{^.*_}//; $__t };
say join(' ', $ENV{A} . " " . $ENV{C});
