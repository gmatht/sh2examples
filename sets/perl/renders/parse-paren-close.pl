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

my $a;
my $b;
my $c;

$a = (9 // '');
$b = (4 // '');
$c = (int(13) // '');  # line 6
print("a=[" . (9) . "]\n");  # line 7
$? = 0 << 8;
print("b=[" . (4) . "]\n");  # line 8
$? = 0 << 8;
print("c=[" . __sh_str(($c)) . "]\n");  # line 9
$? = 0 << 8;
say int((__sh_num(13) + __sh_num(__sh_num($c))));  # line 10
$? = 0 << 8;

exit $? >> 8;
