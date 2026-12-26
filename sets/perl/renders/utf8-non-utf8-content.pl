#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "Test non-UTF-8:");
say join(' ', "accnt");
say join(' ', "exit: " . (($? >> 8)));
