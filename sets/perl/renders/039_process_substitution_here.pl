#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';



sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

print "== Here-string with grep -o ==\n";
$? = 0 << 8;
for my $__m (("some pattern here") =~ /pattern/g) { print $__m, "\n"; }$? = 0 << 8;
say "exit: " . __sh_str((($? >> 8)));  # line 9
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
