#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $result;

((((system("grep", "-q", "pattern", "file.txt")) == 0) && ($result = $result . " match")) || ($result = $result . " no-match"));
say join(' ', $result);
