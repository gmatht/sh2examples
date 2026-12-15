#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';


print "Testing ambiguous operators...\n";
$? = 0 << 8;
say "2**3**2 = " . (512);
$? = 0 << 8;

exit $? >> 8;
