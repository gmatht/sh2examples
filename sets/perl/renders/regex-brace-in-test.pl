#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if ((("abc") eq ("~^[a-z]{1,3}\$"))) {
    say join(' ', "match");
}
