#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "0xDEADBEEF");
say join(' ', "exit: " . (($? >> 8)));
