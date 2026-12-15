#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $i;

for my $__i ((@__sh_args)) {  # line 2
    $i = $__i;
    say $i;
    $? = 0 << 8;
}
my $__sh_loop_rc0 = 0;  # line 3
for my $__i (join(' ', @__sh_args)) {
    $i = $__i;
    say $i;
    $? = 0 << 8;
    $__sh_loop_rc0 = $? >> 8;
}
$? = ($__sh_loop_rc0) << 8;

exit $? >> 8;
