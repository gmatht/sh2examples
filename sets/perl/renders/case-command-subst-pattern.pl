#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (("word") =~ m{^(?:\$\(echo "pattern"\))$}) {
    say join(' ', "matched");
}
