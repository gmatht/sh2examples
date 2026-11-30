#!/usr/bin/env perl
use strict;
use warnings;


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

$? = 0 << 8;  # line 3
if ((__sh_str("word")) =~ /^(?:\$\(echo "pattern"\))$/) {
    print "matched\n";
    $? = 0 << 8;
    $? = 0 << 8;
}

exit $? >> 8;
