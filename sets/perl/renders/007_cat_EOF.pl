#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';



sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

print("alpha\nbeta\ngamma ...\n");
$? = 0 << 8;
print("oyster\nsnapper\nsalmon\n");
$? = 0 << 8;
print "Fin. That is all folks.\n";
$? = 0 << 8;
say "exit: " . __sh_str((($? >> 8)));  # line 15
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
