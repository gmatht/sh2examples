#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';



sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

print "Hello, World!\n";
$? = 0 << 8;
print "Single quoted\n";  # line 2
$? = 0 << 8;
print "String with \"escaped\" quotes\n";
$? = 0 << 8;
print "String with 'single' quotes\n";
$? = 0 << 8;
say "exit: " . __sh_str((($? >> 8)));  # line 6
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
