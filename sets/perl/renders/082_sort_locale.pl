#!/usr/bin/env perl
use strict;
use warnings;


use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

do { my @__pl = split(/\n/, q{c
a
b}); pop @__pl if @__pl && $__pl[$#__pl] eq ''; @__pl = sort { use POSIX qw(setlocale LC_COLLATE); use locale; setlocale(LC_COLLATE, ""); our ($a, $b); $a cmp $b } @__pl; say join("\n", @__pl); $? = 0 << 8; };
say "exit: " . __sh_str((($? >> 8)));  # line 6
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
