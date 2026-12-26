#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
(((system("cd", "/nonexistent/path")) == 0) || ((system("echo", "fallback")) == 0));
say join(' ', "exit: " . (($? >> 8)));
