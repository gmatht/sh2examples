#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
print "hello world\n";
say join(' ', "exit: " . (($? >> 8)));
