#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;
my @FilesystemOptions;

(@FilesystemOptions = ("a", "b", "c"));
$i = "1";
say join(' ', $FilesystemOptions["(2*1)-1"]);
