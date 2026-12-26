#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (($ARGV[0]) =~ m{^(?:"test-pattern")$}) {
    say join(' ', "match");
}
