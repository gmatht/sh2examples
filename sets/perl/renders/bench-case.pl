#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (("hello") =~ m{^(?:.*llo)$}) {
    say join(' ', "case=match");
} elsif (("hello") =~ m{^(?:.*)$}) {
    say join(' ', "case=no");
}
if (("abc") =~ m{^(?:.*llo)$}) {
    say join(' ', "case2=match");
} elsif (("abc") =~ m{^(?:.*)$}) {
    say join(' ', "case2=no");
}
