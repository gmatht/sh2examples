#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my @a;

(@a = ("10", "20", "30", "40"));
if ((1 < ($a[1] + $a[2]))) {
    say join(' ', "arith-test-ok");
} else {
    say join(' ', "arith-test-bad");
}
say join(' ', "done");
