#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "1", "2", "3", "4", "5");
say join(' ', "exit: " . (($? >> 8)));
