#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "hello world");
say join(' ', "exit: " . (($? >> 8)));
