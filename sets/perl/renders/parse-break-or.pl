#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
while (1) {
    $? = 0;
    (do { last; 0 } || ((system("exit", "1")) == 0));
}
printf("parsed OK\n", );
say join(' ', "exit: " . (($? >> 8)));
