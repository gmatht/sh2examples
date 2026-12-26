#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
unlink "\"testfile\"";
printf("parsed OK\n", );
say join(' ', "exit: " . (($? >> 8)));
