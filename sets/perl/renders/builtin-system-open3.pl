#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $hostname;

$hostname = qx{'hostname'};
system("cp", "file1", "file2");
say join(' ', "Hostname: " . $hostname);
