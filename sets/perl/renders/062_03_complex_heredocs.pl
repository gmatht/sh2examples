#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "Testing complex here-documents...");
print "This is a test line\nThis is not a test line\nThis is another test line\n";
say join(' ', "done: " . (($? >> 8)));
