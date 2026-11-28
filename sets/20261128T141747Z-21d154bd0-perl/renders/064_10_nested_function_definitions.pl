#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;
my $outer_var;
my $outer;
my $inner_var;
my $inner;
my $result;

sub outer_func {  # line 4
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    my $outer_var = "outer";
        *inner_func = sub {
        local @__sh_args = @_;
        my $__argc = @__sh_args;
        my $inner_var = "inner";
        $? = 0 << 8;
        say "Outer: $outer_var, Inner: $inner_var";
        $? = 0 << 8;
        $result = int(($outer_var + $inner_var));
        say "Result: $result";
        $? = 0 << 8;
    };
    inner_func();
}
outer_func();  # line 20

exit $? >> 8;
