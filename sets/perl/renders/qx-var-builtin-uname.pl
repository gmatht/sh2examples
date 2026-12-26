#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $os;

$os = qx{'uname' '-s'};
say join(' ', $os);
