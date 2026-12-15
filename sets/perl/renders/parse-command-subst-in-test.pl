#!/usr/bin/env perl
use strict;
use warnings;

sub __sh_num {
    # bash arithmetic, not Perl's numeric context: unset and empty are 0,
    # and so is anything that does not parse as a number (bash warns for the
    # last case, but the value is 0 either way — the surrounding expression
    # must not inherit undef).
    my $__v = shift();
    return 0 if !defined($__v) || $__v eq q{};
    no warnings qw(numeric);
    return 0 + $__v;
}

my $__sh2_tc0;

$__sh2_tc0 = "foo";
if (int(__sh_num($__sh2_tc0)) ne int(0)) {
    print "bar\n";
    $? = 0 << 8;
} else {
    $? = 0 << 8;
}

exit $? >> 8;
