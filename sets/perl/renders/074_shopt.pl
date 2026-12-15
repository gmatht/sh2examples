#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';



sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

$? = 0 << 8;  # line 3
print "Shopt set\n";
$? = 0 << 8;
say "exit: " . __sh_str((($? >> 8)));  # line 6
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
