#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "Testing simple test expressions...");
if ((-f ("file.txt"))) {
    say join(' ', "File exists");
} else {
    say join(' ', "File does not exist");
}
say join(' ', "done: " . (($? >> 8)));
