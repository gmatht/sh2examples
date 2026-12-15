#!/usr/bin/env perl
use strict;
use warnings;
our $CHILD_ERROR = 0;



use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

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

$? = 0 << 8; $CHILD_ERROR = $? >> 8;  # line 3
if ((__sh_str($CHILD_ERROR)) =~ /^(?:0)$/) {
    say int((__sh_num(1) + __sh_num(2)));
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
} else {
    print "other\n";
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
    $? = 0 << 8; $CHILD_ERROR = $? >> 8;
}

exit $? >> 8;
