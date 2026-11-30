#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';



sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

print "hello world\r\n";  # line 2
$? = 0 << 8;
print "goodbye\r\n";  # line 3
$? = 0 << 8;
say "exit: " . __sh_str((($? >> 8)));  # line 5
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
