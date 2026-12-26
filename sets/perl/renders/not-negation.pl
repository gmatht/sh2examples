#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
$? = 0;
(!((system("grep", "-q", "foo", "/dev/null")) == 0));
say join(' ', "exit: " . (($? >> 8)));
