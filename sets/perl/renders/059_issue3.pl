#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if ((scalar(@ARGV) < 2)) {
    say join(' ', "One");
    say join(' ', "Two");
}
