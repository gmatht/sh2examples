#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';



sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

$? = 0 << 8;  # line 4
if ((0+__sh_str(($? >> 8))) == (0+'0')) {
    print "ok\n";
    $? = 0 << 8;
} else {
    $? = 0 << 8;
}

exit $? >> 8;
