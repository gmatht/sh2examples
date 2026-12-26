#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): builtin trap
say join(' ', "Trap set");
say join(' ', "exit: " . (($? >> 8)));
# 1 construct(s) lowered to TODO markers
