#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);

if ((0+scalar(@__sh_args)) < (0+'2')) {
    print "One\n";
    $? = 0 << 8;
    print "Two\n";
    $? = 0 << 8;
} else {
    $? = 0 << 8;
}

exit $? >> 8;
