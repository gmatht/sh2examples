#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;

sub exitScript {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    return "called exitScript";
}
say exitScript("1");
$? = 0 << 8;
say "exit: " . __sh_str((($? >> 8)));  # line 6
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
