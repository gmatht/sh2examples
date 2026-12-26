#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "Hello, World!");
say join(' ', "Single quoted");
say join(' ', "String with \"escaped\" quotes");
say join(' ', "String with 'single' quotes");
say join(' ', "exit: " . (($? >> 8)));
