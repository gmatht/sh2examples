#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $x;

# TODO(unsupported): capture body stmt
$x = qx{};
say join(' ', $x);
# 1 construct(s) lowered to TODO markers
