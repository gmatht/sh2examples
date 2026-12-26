#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
$? = 0;
if (((($? >> 8)) == 0)) {
    say join(' ', "ok");
}
