#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "Testing process substitution...");
say join(' ', "done: " . (($? >> 8)));
