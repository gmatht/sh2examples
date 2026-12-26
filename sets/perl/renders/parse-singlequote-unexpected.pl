#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "test'test");
say join(' ', "exit: " . (($? >> 8)));
