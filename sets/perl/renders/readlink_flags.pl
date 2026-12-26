#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $existing;
my $full;
my $missing;

$existing = qx{'readlink' '-e' '/usr/bin/vi'};
$missing = qx{'readlink' '-m' '/nonexistent/path'};
$full = qx{'readlink' '-f' '/usr/bin/python3'};
say join(' ', "Existing: " . $existing);
say join(' ', "Missing:  " . $missing);
say join(' ', "Full:     " . $full);
