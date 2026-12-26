#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
print "{\n    \"key\": \"value\",\n    \"nested\": {\"inner\": 1}\n}\n";
system("EOF");
say join(' ', "exit: " . (($? >> 8)));
