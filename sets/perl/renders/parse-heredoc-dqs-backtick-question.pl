#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $myvar;

$myvar = qx{'grep' '-E' '^Exec(\\\\[[^]=]*])?=' '/dev/null'};
say join(' ', $myvar);
