#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $opts;

$opts = (((@ARGV // "") ne "") ? @ARGV : "\"--help\"");
say join(' ', $opts);
