#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';



sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

print "1 2 3 4 5\n";
$? = 0 << 8;
print "a b c d e\n";
$? = 0 << 8;
print "1..3 7..9\n";
$? = 0 << 8;
say "exit: " . __sh_str((($? >> 8)));  # line 8
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
