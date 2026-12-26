#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (((@ARGV) =~ m{^.*--view.*$})) {
    say join(' ', "view mode");
}
