#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;
my $var = '';

sub complex_function {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    return "fn args: " . (join(' ', @__sh_args));
}
say complex_function("--long-option=value with spaces", "--array-option", "item1", "item2", "item3", "--flag", "positional argument", ((defined($var) && length($var)) ? $var : "default"), "computed");
$? = 0 << 8;

exit $? >> 8;
