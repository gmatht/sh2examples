#!/usr/bin/env perl
use strict;
use warnings;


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

my $x;
my $n;

$x = ((do { my $__d = __sh_num(3); eval { my $__a = int((__sh_num((__sh_num(__sh_num(($n // ''))) + __sh_num(1))))); my $__m = $__a % ($__d); $__m -= $__d if $__m != 0 && (($__m < 0) != ($__a < 0)); $__m } // '' }) // '');  # line 2
print("x" . "=[" . __sh_str(($x)) . "]\n");
$? = 0 << 8;

exit $? >> 8;
