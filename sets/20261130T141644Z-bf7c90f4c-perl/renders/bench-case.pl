#!/usr/bin/env perl
use strict;
use warnings;


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

if ((__sh_str("hello")) =~ /^(?:.*llo)$/) {
    print "case=match\n";
    $? = 0 << 8;
    } else {
    print "case=no\n";
    $? = 0 << 8;
    }
$? = 0 << 8;
if ((__sh_str("abc")) =~ /^(?:.*llo)$/) {
    print "case2=match\n";
    $? = 0 << 8;
    $? = 0 << 8;
} else {
    print "case2=no\n";
    $? = 0 << 8;
    $? = 0 << 8;
}

exit $? >> 8;
