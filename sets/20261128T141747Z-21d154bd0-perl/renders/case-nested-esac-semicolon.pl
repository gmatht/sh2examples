#!/usr/bin/env perl
use strict;
use warnings;
our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);

$? = 0 << 8;  # line 3
if (($__sh_args[0]) =~ /^(?:a)$/) {
    $? = 0 << 8;
    if (($__sh_args[1]) =~ /^(?:x)$/) {
        print "x\n";
        $? = 0 << 8;
        $? = 0 << 8;
    }
} elsif (($__sh_args[0]) =~ /^(?:b)$/) {
    print "b\n";
    $? = 0 << 8;
    $? = 0 << 8;
}

exit $? >> 8;
