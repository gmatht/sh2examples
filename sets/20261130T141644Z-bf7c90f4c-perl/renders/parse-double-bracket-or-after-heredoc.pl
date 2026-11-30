#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';



sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

if ((-d '/path1' || -d '/path2')) {
    print "found\n";
    $? = 0 << 8;
} else {
    $? = 0 << 8;
}
say "done: " . __sh_str((($? >> 8)));  # line 12
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
