#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if ((-d ("/run/systemd/system"))) {
    say join(' ', "systemd");
}
say join(' ', "exit: " . (($? >> 8)));
