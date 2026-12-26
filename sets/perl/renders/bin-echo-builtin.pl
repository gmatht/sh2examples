#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
system("/bin/echo", "-e", "hello world");
say join(' ', "exit: " . (($? >> 8)));
