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

my @arr;
my $i;
my $arr;

@arr = ("10", "20", "30");  # line 3
$i = (1 // '');  # line 4
say int((__sh_num($arr[__sh_num(__sh_num($i))]) * __sh_num(2)));  # line 5
$? = 0 << 8;
say int((__sh_num($arr[__sh_num(0)]) + __sh_num($arr[__sh_num(2)])));  # line 6
$? = 0 << 8;
say int(((0+(__sh_num($arr[__sh_num(1)]) + __sh_num($arr[__sh_num(2)]))) & (0+50)));  # line 7
$? = 0 << 8;

exit $? >> 8;
