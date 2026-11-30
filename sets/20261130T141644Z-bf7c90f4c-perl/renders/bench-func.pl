#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;

sub f {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    return "f-called";
}
say f();
say f();
$? = 0 << 8;

exit $? >> 8;
