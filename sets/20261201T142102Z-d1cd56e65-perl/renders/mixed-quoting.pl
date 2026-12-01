#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $x;
my $y;
my $z;

$x = (__sh_str(($ENV{HOME})) . "/file" // '');  # line 3
$y = ("literal string" // '');  # line 4
$z = (__sh_str(($x)) . " with " . ("literal string") . " and " . __sh_str(($x)) . "ext" // '');
say $z;  # line 6
$? = 0 << 8;
print("y=[literal string]\n");
$? = 0 << 8;
print("x" . "=[" . __sh_str(($x)) . "]\n");
$? = 0 << 8;

exit $? >> 8;
