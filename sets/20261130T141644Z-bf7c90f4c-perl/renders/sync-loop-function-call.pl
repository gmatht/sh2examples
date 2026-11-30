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

our $__SH2_AE;

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $__argc = @ARGV;
my $i;

sub f {
    local @__sh_args = @_;
    my $__argc = @__sh_args;
    return (__sh_num(__sh_num((do { no warnings; my $__t = ($__sh_args[0]); !(defined($__t) && length($__t)) && ($__SH2_AE = 1); $__t }))) + __sh_num(__sh_num((do { no warnings; my $__t = ($__sh_args[0]); !(defined($__t) && length($__t)) && ($__SH2_AE = 1); $__t }))));
}
$i = ("0" // '');
my $__sh_loop_rc0 = 0;
while (int(__sh_num($i)) < int(5)) {
    say f($i);
    $? = 0 << 8;
    $i = (int((__sh_num(__sh_num($i)) + __sh_num(1))) // '');
    $__sh_loop_rc0 = $? >> 8;
}
$? = ($__sh_loop_rc0) << 8;

exit $? >> 8;
