#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "rmdir /tmp/emptydir");
say join(' ', "exit: " . (($? >> 8)));
