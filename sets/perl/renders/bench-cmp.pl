#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
(("abc") eq ("abc"));
say join(' ', "eq=" . (($? >> 8)));
(("abc") ne ("xyz"));
say join(' ', "ne=" . (($? >> 8)));
(5 < 10);
say join(' ', "lt=" . (($? >> 8)));
