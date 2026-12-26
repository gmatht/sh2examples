#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "hello world");
say join(' ', "done: " . (($? >> 8)));
