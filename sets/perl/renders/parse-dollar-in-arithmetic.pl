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

our @__sh_args;
our $__sh_args_n;
@__sh_args = @ARGV;
$__sh_args_n = scalar(@__sh_args);
my $n;

$__SH2_AE = 0;  # line 6
do { my @__sh_ae = ((__sh_num((__sh_num(__sh_num((do { no warnings; my $__t = ($__sh_args[0]); !(defined($__t) && length($__t)) && ($__SH2_AE = 1); $__t }))) * __sh_num(100))) + __sh_num(__sh_num((do { no warnings; my $__t = ($__sh_args[1]); !(defined($__t) && length($__t)) && ($__SH2_AE = 1); $__t }))))); if ($__SH2_AE) {$? = 1 << 8; } else { say $__sh_ae[0];$? = 0 << 8; } };
print("n" . "=[" . __sh_str((($n // ''))) . "]\n");
$? = 0 << 8;

exit $? >> 8;
