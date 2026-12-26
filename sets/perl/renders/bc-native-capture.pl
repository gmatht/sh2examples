#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;
my $n;
my $sum;

qx{'echo' '2+3' | 'bc'};
qx{'echo' 'scale=2; 5/2' | 'bc'};
qx{'echo' '2^10' | 'bc'};
qx{'echo' '7 % 3' | 'bc'};
qx{'echo' '-2^2' | 'bc'};
qx{'echo' '0.5+0.25' | 'bc'};
qx{'echo' 'sqrt(25)' | 'bc'};
for my $__loop_n ("4", "9", "16", "25", "100") {
    $n = $__loop_n;
    # TODO(unsupported): capture body stmt
    say join(' ', "sqrt(" . $n . ") = " . qx{});
}
$sum = "0";
for my $__loop_i ("1", "2", "3", "4", "5") {
    $i = $__loop_i;
    # TODO(unsupported): capture body stmt
    $sum = qx{};
}
say join(' ', "sum=" . $sum);
# 2 construct(s) lowered to TODO markers
