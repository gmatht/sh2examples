#!/usr/bin/env perl
use strict;
use warnings;


use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

$? = (('foo' eq 'bar') ? 0 : 1) << 8;
do { my $__x = 'a=b'; $__x =~ s{=}{:}; print STDOUT $__x, "\n"; }; $? = 0 << 8;say "exit: " . __sh_str((($? >> 8)));  # line 7
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
