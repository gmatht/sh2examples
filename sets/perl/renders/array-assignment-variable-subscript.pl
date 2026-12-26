#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my @FilesystemOptions;

(@FilesystemOptions = ("a", "b", "c"));
say join(' ', $FilesystemOptions["(2*1)-1"]);
