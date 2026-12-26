#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): capture body stmt
qx{ | 'wc' '-l'};
say join(' ', "exit: " . (($? >> 8)));
# 1 construct(s) lowered to TODO markers
