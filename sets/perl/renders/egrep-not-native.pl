#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $result;

$result = qx{'egrep' '^pattern' '/dev/null'};
say join(' ', $result);
