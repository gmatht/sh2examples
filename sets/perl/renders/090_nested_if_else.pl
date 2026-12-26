#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if ((("hello") eq ("hello"))) {
    say join(' ', "greeting");
} elsif ((("hello") eq ("bye"))) {
    say join(' ', "farewell");
} else {
    say join(' ', "unknown");
}
