#!/usr/bin/env perl
use strict;
use warnings;
my $config;

# TODO(unsupported): capture body stmt
$config = qx{};
printf("%s=[%s]\n", "config", $config);
# 1 construct(s) lowered to TODO markers
