#!/usr/bin/env perl
use strict;
use warnings;


use feature 'say';

sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

$ENV{LANG} = "C";  # line 5
$? = (('a' eq 'a') ? 0 : 1) << 8;
print("parsed OK\n");
$? = 0 << 8;
say "done: " . __sh_str((($? >> 8)));  # line 9
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
