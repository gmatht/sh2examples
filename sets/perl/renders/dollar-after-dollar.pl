#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', join(' ', split(' ', (($? >> 8)))));
say join(' ', @ARGV);
say join(' ', @ARGV);
