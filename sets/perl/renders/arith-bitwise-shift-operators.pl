#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', ((5 + 3) & 12));
say join(' ', (1 << 4));
say join(' ', (32 >> 2));
say join(' ', (7 | 8));
say join(' ', (12 ^ 5));
say join(' ', (~0));
