#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
printf("%s [Y/n] %s\n", "a", "b");
say join(' ', "exit: " . (($? >> 8)));
