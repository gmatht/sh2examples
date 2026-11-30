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

our $__SH2_AE;

my $j;
my @arr;
my $arr;

$j = ("0" // '');  # line 3
@arr = ("a", "b", "c");  # line 4
$j = ((__sh_num(__sh_num($j)) + __sh_num((do { my $__d = __sh_num(__sh_num((do { no warnings; my $__t = (scalar(@arr)); !(defined($__t) && length($__t)) && ($__SH2_AE = 1); $__t }))); eval { int((__sh_num(100)) / ($__d)) } // '' }))) // '');  # line 5
say $j;  # line 6
$? = 0 << 8;
print("arr" . "=[" . __sh_str((((defined($arr[0]) && length($arr[0])) ? $arr[0] : q{}))) . "]\n");
$? = 0 << 8;

exit $? >> 8;
