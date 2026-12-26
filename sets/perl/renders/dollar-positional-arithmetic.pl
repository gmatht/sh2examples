#!/usr/bin/env perl
use strict;
use warnings;
my $n;

# TODO(unsupported): redirect specs
# TODO(unsupported): redirect specs
(do {
    $n = ($ARGV[0] + 0);
} && ((system("test", $n, "=", $ARGV[0])) == 0));
printf("%s=[%s]\n", "n", $n);
# 2 construct(s) lowered to TODO markers
