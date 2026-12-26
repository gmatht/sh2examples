#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (system("test", "-t", "1")) {
    say join(' ', "stdout is a terminal");
}
say join(' ', "exit: " . (($? >> 8)));
