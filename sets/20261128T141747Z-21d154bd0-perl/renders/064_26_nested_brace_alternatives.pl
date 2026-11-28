#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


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
print("done: " . (($? >> 8)), "\n");  # line 20
$? = 0 << 8;
$? = 0 << 8;

exit $? >> 8;
