#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

my $__nocasematch = 0;

$? = 0 << 8;  # line 4
$__nocasematch = 1;$? = 0 << 8;  # line 5
print "Extended glob patterns enabled\n";
$? = 0 << 8;
say "exit: " . __sh_str((($? >> 8)));  # line 9
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
