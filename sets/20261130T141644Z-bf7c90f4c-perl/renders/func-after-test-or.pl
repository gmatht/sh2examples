#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;

$? = ((($ENV{VAR} // '') ne "") ? 0 : 1) << 8;
if (($? >> 8) != 0) {
    $ENV{VAR} = ("default" // '');
}
sub my_func {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    return "hello";
}
say my_func();
$? = 0 << 8;

exit $? >> 8;
