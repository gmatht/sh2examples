#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (((-d ("/tmp")) || (-d ("/var")))) {
    say join(' ', "ok");
}
say join(' ', "exit: " . (($? >> 8)));
