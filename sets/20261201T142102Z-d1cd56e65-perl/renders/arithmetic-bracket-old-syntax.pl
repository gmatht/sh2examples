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

$i = ("0" // '');  # line 3
$i = ((__sh_num(__sh_num($i)) + __sh_num(1)) // '');  # line 4
$j = ((__sh_num(__sh_num($j)) + __sh_num(1)) // '');  # line 5
say join(' ', grep { defined($_) && length($_) } split(/\s+/, __sh_str($i)), split(/\s+/, __sh_str($j)));  # line 6
$? = 0 << 8;

exit $? >> 8;
