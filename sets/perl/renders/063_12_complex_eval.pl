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

my $index;

my $var;
my %array;
my $result;
my $array;

$result = ((__sh_num(__sh_num((do { no warnings; my $__t = (((defined(($var // '')) && length(($var // ''))) ? ($var // '') : "0")); !(defined($__t) && length($__t)) && ($__SH2_AE = 1); $__t }))) + __sh_num(__sh_num((do { no warnings; my $__t = (((defined($array{((defined(($index // '')) && length(($index // ''))) ? ($index // '') : "0")}) && length($array{((defined(($index // '')) && length(($index // ''))) ? ($index // '') : "0")})) ? $array{((defined(($index // '')) && length(($index // ''))) ? ($index // '') : "0")} : "0")); !(defined($__t) && length($__t)) && ($__SH2_AE = 1); $__t })))) // '');
say "Eval result: " . __sh_str((($result // '')));  # line 5
$? = 0 << 8;

exit $? >> 8;
