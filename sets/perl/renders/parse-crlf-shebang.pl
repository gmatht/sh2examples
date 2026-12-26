#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "hello\r");
say join(' ', "exit: " . (($? >> 8)));
