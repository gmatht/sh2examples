#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): set options
say join(' ', "== Advanced brace expansion ==");
say join(' ', "a1", "a2", "a3", "b1", "b2", "b3", "c1", "c2", "c3");
say join(' ', "1", "3", "5", "7", "9");
say join(' ', "a", "d", "g", "j", "m", "p", "s", "v", "y");
say join(' ', "exit: " . (($? >> 8)));
# 1 construct(s) lowered to TODO markers
