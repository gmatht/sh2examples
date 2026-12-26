#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $prev;

if (($prev) =~ m{^(?:\$\(echo "foo\|bar"\))$}) {
    say join(' ', "matched");
}
