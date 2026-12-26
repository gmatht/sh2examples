#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
print "alpha\nbeta\ngamma ...\n";
print "oyster\nsnapper\nsalmon\n";
say join(' ', "Fin. That is all folks.");
say join(' ', "exit: " . (($? >> 8)));
