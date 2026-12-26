#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "1", "2", "3", "4", "5", "6", "7", "8", "9", "10");
say join(' ', "a", "b", "c");
say join(' ', "file.txt", "file.md");
say join(' ', "exit: " . (($? >> 8)));
