#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';



sub __sh_str {
    my $__v = shift();
    return defined($__v) ? $__v : q{};
}

print "ax/pz ax/qz ayz\n";  # line 8
$? = 0 << 8;
print "ad bd cd\n";  # line 9
$? = 0 << 8;
print "src/main/a src/main/b src/test/a src/test/b docs/a docs/b\n";  # line 10
$? = 0 << 8;
print "file.txt file.bak file.orig\n";  # line 11
$? = 0 << 8;
print "prexpost preypost\n";  # line 12
$? = 0 << 8;
print "source.bat source.c\n";  # line 17
$? = 0 << 8;
print("pre");  # line 18
$? = 0 << 8;
print "xpost ypost\n";  # line 18
$? = 0 << 8;
say "done: " . __sh_str((($? >> 8)));  # line 20
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
