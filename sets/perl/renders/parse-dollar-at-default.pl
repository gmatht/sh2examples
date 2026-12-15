#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $opts;

$opts = (((defined(join(' ', @__sh_args)) && length(join(' ', @__sh_args))) ? join(' ', @__sh_args) : "--help") // '');  # line 3
say $opts;  # line 4
$? = 0 << 8;

exit $? >> 8;
