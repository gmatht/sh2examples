#!/usr/bin/env perl
use strict;
use warnings;
my $x;

# TODO(unsupported): capture body stmt
$x = qx{};
printf("result=[%s]\n", $x);
# 1 construct(s) lowered to TODO markers
