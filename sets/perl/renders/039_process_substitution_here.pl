#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): set options
say join(' ', "== Here-string with grep -o ==");
# TODO(unsupported): call grepMatches
0;
say join(' ', "exit: " . (($? >> 8)));
# 2 construct(s) lowered to TODO markers
