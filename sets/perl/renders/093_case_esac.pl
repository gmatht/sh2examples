#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (("hello") =~ m{^(?:hello)$}) {
    say join(' ', "Hi!");
} elsif (("hello") =~ m{^(?:bye)$}) {
    say join(' ', "Bye!");
} elsif (("hello") =~ m{^(?:.*)$}) {
    say join(' ', "Other");
}
