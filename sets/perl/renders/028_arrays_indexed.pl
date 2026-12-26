#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $arr;
my $x;
my @arr;

# TODO(unsupported): set options
say join(' ', "== Indexed arrays ==");
(@arr = ("one", "two", "three"));
say join(' ', $arr[1]);
say join(' ', scalar(@arr));
for my $__loop_x (@arr) {
    $x = $__loop_x;
    printf("%s ", $x);
}
say "";
# 1 construct(s) lowered to TODO markers
