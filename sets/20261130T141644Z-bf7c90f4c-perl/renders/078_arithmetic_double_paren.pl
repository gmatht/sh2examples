#!/usr/bin/env perl
use strict;
use warnings;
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

my $i;
my $j;

$i = (int(2) // '');
say "i=" . __sh_str(($i));  # line 5
$? = 0 << 8;
$j = ((__sh_num(($i++)) + __sh_num((++$i))) // '');  # line 6
say "j=" . __sh_str(($j));  # line 7
$? = 0 << 8;

exit $? >> 8;
