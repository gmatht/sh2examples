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
my $x;
my $y;

sub mul_xy {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    $x = ($__sh_args[0] // '');
    $y = ($__sh_args[1] // '');
    return int((__sh_num(__sh_num($x)) * __sh_num(__sh_num($y))));
}
say mul_xy("3", "4");
$? = 0 << 8;

exit $? >> 8;
