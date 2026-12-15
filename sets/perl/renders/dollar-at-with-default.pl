#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $ARGS;

$ARGS = (((defined(join(' ', @__sh_args)) && length(join(' ', @__sh_args))) ? join(' ', @__sh_args) : "default") // '');  # line 4
$ENV{ARGS} = ${ARGS} if exists $ENV{ARGS};
say $ARGS;  # line 5
$? = 0 << 8;

exit $? >> 8;
