#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $f;

# TODO(unsupported): capture body stmt
for my $__loop_f (qx{}) {
    $f = $__loop_f;
    say join(' ', $f);
}
# 1 construct(s) lowered to TODO markers
