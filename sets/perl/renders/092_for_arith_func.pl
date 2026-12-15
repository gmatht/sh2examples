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

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;
my $n;
my $i;
my $result;

sub factorial {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    my $n = $__sh_args[0];
        my $result = ("1" // '');
    my $i;
    $i = (int($i=2) // '');
    my $__sh_loop_rc0 = 0;
    while (($i <= $n)) {
        $result = (int((__sh_num(__sh_num($result)) * __sh_num(__sh_num($i)))) // '');
        $? = (((($i++)) != 0) ? 0 : 1) << 8;
        $__sh_loop_rc0 = $? >> 8;
    }
$? = ($__sh_loop_rc0) << 8;
    return $result;
}
say factorial("5");
say factorial("6");
$? = 0 << 8;

exit $? >> 8;
