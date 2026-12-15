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

sub f {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    if (1) {
        $? = 0 << 8;
        print("hello\n");
        $? = 0 << 8;
    } else {
        $? = 0 << 8;
    }
}
f();  # line 10
say "exit: " . __sh_str((($? >> 8)));  # line 12
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
