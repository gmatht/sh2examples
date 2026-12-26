#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
qx{'find' '.' '-name' '*.sh' | 'head' '-3'};
say join(' ', "exit: " . (($? >> 8)));
