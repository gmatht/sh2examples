#!/usr/bin/env perl
use strict;
use warnings;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $needop;

$? = 0 << 8;
if ((__sh_str(($needop // ''))) =~ /^(?:)$/) {
    print "empty\n";
    $? = 0 << 8;
    $? = 0 << 8;
} else {
}

exit $? >> 8;
