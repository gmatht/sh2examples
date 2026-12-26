#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): pipeline stmt
say join(' ', "exit: " . (($? >> 8)));
# 1 construct(s) lowered to TODO markers
