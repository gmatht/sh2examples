#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
while (do {
    say join(' ', "checking...");
    system("test", "-f", "/tmp/somefile");
}) {
    say join(' ', "file exists");
    last;
}
say join(' ', "exit: " . (($? >> 8)));
