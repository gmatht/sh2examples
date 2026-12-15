#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';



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

say int(((0+(__sh_num(5) + __sh_num(3))) & (0+12)));  # line 3
$? = 0 << 8;
say int(((0+1) << (0+4)));  # line 4
$? = 0 << 8;
say int(((0+32) >> (0+2)));  # line 5
$? = 0 << 8;
say int(((0+7) | (0+8)));  # line 6
$? = 0 << 8;
say int(((0+12) ^ (0+5)));  # line 7
$? = 0 << 8;
say int(-(0) - 1);  # line 8
$? = 0 << 8;

exit $? >> 8;
