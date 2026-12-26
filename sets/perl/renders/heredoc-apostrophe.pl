#!/usr/bin/env perl
use strict;
use warnings;
my $result;

# TODO(unsupported): capture body stmt
$result = qx{};
printf("heredoc content=[%s]\n", $result);
# 1 construct(s) lowered to TODO markers
