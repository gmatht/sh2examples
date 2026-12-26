#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $result;

$result = qx{'sed' '-n' '1p' '/some/file'};
say join(' ', $result);
