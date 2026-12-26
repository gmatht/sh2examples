#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (($ARGV[0]) =~ m{^(?:on)$}) {
    say join(' ', "Please", "rerun", "\\`" . $0, "on'");
}
