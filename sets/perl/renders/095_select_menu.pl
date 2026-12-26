#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
qx{'echo' 'select' | 'head' '-1'};
say join(' ', "exit: " . (($? >> 8)));
