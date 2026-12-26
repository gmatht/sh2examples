#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $result;

$result = qx{'echo' \$(( qx\{wc -l < /etc/passwd\} + qx\{wc -l < /etc/group\} ))};
say join(' ', "Total lines: " . $result);
