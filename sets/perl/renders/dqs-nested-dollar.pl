#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $name;

# TODO(unsupported): capture body stmt
$name = qx{};
say join(' ', $name);
# 1 construct(s) lowered to TODO markers
