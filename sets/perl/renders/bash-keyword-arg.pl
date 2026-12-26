#!/usr/bin/env perl
use strict;
use warnings;
my $result;

# TODO(unsupported): capture body stmt
$result = qx{};
printf("awk result=[%s]\n", $result);
# 1 construct(s) lowered to TODO markers
