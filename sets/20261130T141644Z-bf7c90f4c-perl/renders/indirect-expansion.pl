#!/usr/bin/env perl
use strict;
use warnings;

use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $s;
my @a;
my %h;
my $u;

$s = ("set" // '');  # line 5
@a = ("x", "y");  # line 6
%h = ("k1", "v1", "k2", "v2");  # line 7
say "scalar=" . __sh_str((join(' ', (defined $s ? "0" : q{}))));  # line 8
say "array=" . __sh_str((join(' ', join(' ', 0 .. $#a))));  # line 9
say "hash=" . __sh_str((join(' ', sort keys %h)));  # line 10
do {  undef $u; delete $ENV{u};  # line 11
$? = 0 << 8; };
say "unset=" . __sh_str((join(' ', (defined $u ? "0" : q{}))));  # line 12
$? = 0 << 8;

exit $? >> 8;
