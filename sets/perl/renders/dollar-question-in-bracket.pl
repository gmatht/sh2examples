#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): capture body stmt
$ENV{LIBSSL} = qx{};
if (((($? >> 8)) == 2)) {
    printf("LIBSSL=[%s]\n", $ENV{LIBSSL});
    say join(' ', "error");
}
# 1 construct(s) lowered to TODO markers
