#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (system("test", "-n", (defined($ENV{MYVAR}) ? "set" : ""))) {
    say join(' ', "MYVAR is set");
}
