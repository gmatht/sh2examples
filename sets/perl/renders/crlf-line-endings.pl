#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "hello world\r");
say join(' ', "goodbye\r");
say join(' ', "exit: " . (($? >> 8)));
