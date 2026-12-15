#!/usr/bin/env perl
use strict;
use warnings;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $prev;

$? = 0 << 8;  # line 4
if ((__sh_str(($prev // ''))) =~ /^(?:\$\(echo "foo\|bar"\))$/) {
    print "matched\n";
    $? = 0 << 8;
    $? = 0 << 8;
}

exit $? >> 8;
