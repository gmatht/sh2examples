#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $script_dir;

# TODO(unsupported): capture body stmt
$script_dir = qx{};
say join(' ', $script_dir);
# 1 construct(s) lowered to TODO markers
