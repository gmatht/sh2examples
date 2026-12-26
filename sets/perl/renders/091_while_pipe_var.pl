#!/usr/bin/env perl
use strict;
use warnings;
my $count;

$count = "0";
# TODO(unsupported): capture body stmt
qx{ | 'head' '-3'};
# 1 construct(s) lowered to TODO markers
