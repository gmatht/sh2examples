#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "chmod 600 myfile");
say join(' ', "exit: " . (($? >> 8)));
