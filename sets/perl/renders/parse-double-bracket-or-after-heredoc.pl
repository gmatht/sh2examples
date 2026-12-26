#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (((-d ("/path1")) || (-d ("/path2")))) {
    say join(' ', "found");
}
say join(' ', "done: " . (($? >> 8)));
