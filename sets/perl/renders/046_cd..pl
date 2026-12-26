#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
chdir("..") or die "cd: $!\n";
system("ls");
say join(' ', "exit: " . (($? >> 8)));
