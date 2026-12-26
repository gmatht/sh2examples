#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
printf("parsed OK\n", );
say join(' ', "exit: " . (($? >> 8)));
