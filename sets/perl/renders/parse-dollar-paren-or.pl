#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $x;
my $r;

$r = ("hello" // '');
if (($? >> 8) != 0) {
    $x = (($? >> 8) // '');
}
say ($r // '');  # line 10
$? = 0 << 8;
print("x" . "=[" . __sh_str((($x // ''))) . "]\n");
$? = 0 << 8;

exit $? >> 8;
