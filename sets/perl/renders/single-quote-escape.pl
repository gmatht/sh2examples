#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "it's works");
say join(' ', "exit: " . (($? >> 8)));
