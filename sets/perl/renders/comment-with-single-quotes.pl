#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
printf("parsed single-quotes in comments OK\n", );
say join(' ', "done: " . (($? >> 8)));
