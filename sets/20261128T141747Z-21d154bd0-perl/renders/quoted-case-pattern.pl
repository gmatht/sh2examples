#!/usr/bin/env perl
use strict;
use warnings;
our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);

$? = 0 << 8;  # line 1
if (($__sh_args[0]) =~ /^(?:test-pattern)$/) {
    print "match\n";
    $? = 0 << 8;
    $? = 0 << 8;
}

exit $? >> 8;
