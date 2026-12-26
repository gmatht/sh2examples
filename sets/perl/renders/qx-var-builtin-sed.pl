#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $all_interfaces;

# TODO(unsupported): capture body stmt
$all_interfaces = qx{};
say join(' ', $all_interfaces);
# 1 construct(s) lowered to TODO markers
