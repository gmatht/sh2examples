#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $result;

# TODO(unsupported): capture body stmt
$result = qx{};
say join(' ', $result);
# 1 construct(s) lowered to TODO markers
