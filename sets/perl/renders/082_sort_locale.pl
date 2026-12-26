#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
qx{'printf' 'c\\\\na\\\\nb\\\\n' | 'sort'};
say join(' ', "exit: " . (($? >> 8)));
