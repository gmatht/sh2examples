#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $arr;
my $x;
my @arr;
my %map;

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
say join(' ', "== Associative arrays ==");
$map{"foo"} = "bar";
$map{"answer"} = "42";
$map{"two"} = "1 + 1";
say join(' ', $map{"foo"});
say join(' ', $map{"answer"});
# TODO(unsupported): capture body stmt
qx{ | 'sort'};
# 2 construct(s) lowered to TODO markers
