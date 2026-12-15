#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';



sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

print "0x1234\n";  # line 2
$? = 0 << 8;
say "hex_val: " . (255);  # line 3
$? = 0 << 8;
say "done: " . __sh_str((($? >> 8)));  # line 4
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
