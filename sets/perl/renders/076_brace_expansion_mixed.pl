#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "1", "2", "3", "4", "5");
say join(' ', "a", "b", "c", "d", "e");
say join(' ', "1..3", "7..9");
say join(' ', "exit: " . (($? >> 8)));
