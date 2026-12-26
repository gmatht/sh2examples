#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "chown root:root /tmp/testfile");
say join(' ', "exit: " . (($? >> 8)));
