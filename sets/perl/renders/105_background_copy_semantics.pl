#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $x;

$x = "1";
# TODO(unsupported): background
{
    $x = "2";
};
# TODO(unsupported): builtin wait
say join(' ', "x=" . $x);
# 2 construct(s) lowered to TODO markers
