#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
sub f {
    if (1) {
        $? = 0;
        print "hello\n";
    }
}
f();
say join(' ', "exit: " . (($? >> 8)));
