#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $r;
my $x;

# TODO(unsupported): capture body stmt
# TODO(unsupported): capture body stmt
# TODO(unsupported): capture body stmt
# TODO(unsupported): capture body stmt
# TODO(unsupported): capture body stmt
# TODO(unsupported): capture body stmt
# TODO(unsupported): capture body stmt
# TODO(unsupported): capture body stmt
(($r = qx{}) || do {
    $x = (($? >> 8));
});
say join(' ', $r);
printf("%s=[%s]\n", "x", $x);
# 8 construct(s) lowered to TODO markers
