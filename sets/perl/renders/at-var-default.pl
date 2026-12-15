#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $OPTS;

$OPTS = (((defined(join(' ', @__sh_args)) && length(join(' ', @__sh_args))) ? join(' ', @__sh_args) : "default") // '');  # line 3
$ENV{OPTS} = ${OPTS} if exists $ENV{OPTS};
say $OPTS;  # line 4
$? = 0 << 8;

exit $? >> 8;
