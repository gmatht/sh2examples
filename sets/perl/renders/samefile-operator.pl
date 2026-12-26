#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
(((system("test", "/path", "-ef", "/other")) == 0) && ((system("echo", "same")) == 0));
say join(' ', "exit: " . (($? >> 8)));
