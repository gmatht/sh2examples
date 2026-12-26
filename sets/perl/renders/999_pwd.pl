#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
system("basename", qx{'pwd'});
say join(' ', "exit: " . (($? >> 8)));
