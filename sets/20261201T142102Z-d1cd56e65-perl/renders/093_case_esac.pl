#!/usr/bin/env perl
use strict;
use warnings;


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

$? = 0 << 8;
if ((__sh_str("hello")) =~ /^(?:hello)$/) {
    print "Hi!\n";
    $? = 0 << 8;
    $? = 0 << 8;
} elsif ((__sh_str("hello")) =~ /^(?:bye)$/) {
    print "Bye!\n";
    $? = 0 << 8;
    $? = 0 << 8;
} else {
    print "Other\n";
    $? = 0 << 8;
    $? = 0 << 8;
}

exit $? >> 8;
