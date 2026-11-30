#!/usr/bin/env perl
use strict;
use warnings;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $__sh2_tc0;

$__sh2_tc0 = "hello";
if (length(__sh_str($__sh2_tc0)) ne 0) {
    print "non-empty\n";
    $? = 0 << 8;
} else {
    $? = 1 << 8;
}

exit $? >> 8;
