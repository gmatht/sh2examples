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

my $s;
my $i;

$s = ("0" // '');  # line 4
$i = ("0" // '');
my $__sh_loop_rc0 = 0;
while (int(__sh_num($i)) < int(100)) {
    $s = (int((__sh_num(__sh_num($s)) + __sh_num(__sh_num($i)))) // '');
    $i = (int((__sh_num(__sh_num($i)) + __sh_num(1))) // '');
    $__sh_loop_rc0 = $? >> 8;
}
$? = ($__sh_loop_rc0) << 8;
say "sum=" . __sh_str(($s));  # line 10
$? = 0 << 8;

exit $? >> 8;
