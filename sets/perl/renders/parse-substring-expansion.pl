#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);

@__sh_args = ($__sh_args[0], $__sh_args[1], $__sh_args[2]);  # line 2
$__sh_args_n = scalar(@__sh_args);
say join(' ', @__sh_args[2..$#__sh_args]);  # line 3
$? = 0 << 8;

exit $? >> 8;
