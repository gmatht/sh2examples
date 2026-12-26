#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $relative;

$relative = qx{'readlink' '-f' '/usr/bin/corepack'};
say join(' ', "Corepack resolves to: " . $relative);
