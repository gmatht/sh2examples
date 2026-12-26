#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if ((-f ("file.txt"))) {
    say join(' ', "File exists");
} else {
    say join(' ', "File does not exist");
}
say join(' ', "exit: " . (($? >> 8)));
