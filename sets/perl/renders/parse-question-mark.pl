#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (((($? >> 8)) == 0)) {
    say join(' ', "success");
}
