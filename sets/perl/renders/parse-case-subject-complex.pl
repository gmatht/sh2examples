#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (($ARGV[0] . "-" . qx{'uname' '-s'}) =~ m{^(?:regex-Linux)$}) {
    say join(' ', "Linux");
} elsif (($ARGV[0] . "-" . qx{'uname' '-s'}) =~ m{^(?:regex-.*)$}) {
    say join(' ', "Other: " . qx{'uname' '-s'});
}
