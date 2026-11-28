#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);

$? = 0 << 8;  # line 2
if (($__sh_args[0]) =~ /^(?:on)$/) {
    say join(' ', "Please", "rerun", "\\`" . ($0), "on'");
    $? = 0 << 8;
}

exit $? >> 8;
