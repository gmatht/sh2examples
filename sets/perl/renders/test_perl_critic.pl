#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "Testing Perl::Critic integration");
say join(' ', "exit: " . (($? >> 8)));
