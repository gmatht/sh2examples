#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
print "hello world\n";
system("EOF");
say join(' ', "exit: " . (($? >> 8)));
