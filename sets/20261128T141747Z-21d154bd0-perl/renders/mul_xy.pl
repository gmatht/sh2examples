#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;
my $x;
my $y;

sub mul_xy {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    $x = $__sh_args[0];
    $y = $__sh_args[1];
    return int(($x * $y));
}
say mul_xy("3", "4");
$? = 0 << 8;

exit $? >> 8;
