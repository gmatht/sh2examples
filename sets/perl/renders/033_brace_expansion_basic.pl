#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): set options
say join(' ', "== Basic brace expansion ==");
say join(' ', "1", "2", "3", "4", "5");
say join(' ', "a", "b", "c");
say join(' ', "00", "02", "04");
say join(' ', "exit: " . (($? >> 8)));
# 1 construct(s) lowered to TODO markers
