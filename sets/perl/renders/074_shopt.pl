#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): shopt
1;
say join(' ', "Shopt set");
say join(' ', "exit: " . (($? >> 8)));
# 1 construct(s) lowered to TODO markers
