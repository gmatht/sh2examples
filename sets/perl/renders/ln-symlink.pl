#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "ln -s target link_name");
say join(' ', "exit: " . (($? >> 8)));
