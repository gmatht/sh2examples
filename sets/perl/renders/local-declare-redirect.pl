#!/usr/bin/env perl
use strict;
use warnings;


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

$? = 0 << 8;  # line 3
if ((__sh_str("x")) =~ /^(?:\$\(echo "pattern"\))$/) {
    open(my $__sh2_rfh0, '>', "/dev/null") or die "Cannot write to /dev/null: $!\n";
    my $__sh2_rsel0 = select($__sh2_rfh0);
    $| = 1;
    my $testvar;
    select($__sh2_rsel0); close($__sh2_rfh0);
}

exit $? >> 8;
