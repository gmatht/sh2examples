#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $system;

$system = qx{'uname' '-s'};
say join(' ', $system);
