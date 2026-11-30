#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $X;

$X = ("test" // '');
$ENV{X} = ${X} if exists $ENV{X};
$? = 0 << 8;
say "--x=" . __sh_str(($X));
$? = 0 << 8;
if (($? >> 8) != 0) {
    $X = ("0" // '');
    $ENV{X} = ${X} if exists $ENV{X};
}

exit $? >> 8;
