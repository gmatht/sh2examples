#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
while (1) {
    $? = 0;
    say join(' ', "loop");
    $? = 0;
    last;
}
say join(' ', "status: " . "ok");
