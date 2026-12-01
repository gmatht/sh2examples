#!/usr/bin/env perl
use strict;
use warnings;

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $x;

$? = 0 << 8;
if ((__sh_str(($x // ''))) =~ /^(?:a)$/) {
} else {
}
print("parsed OK\n");
$? = 0 << 8;

exit $? >> 8;
