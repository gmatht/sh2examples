#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
$ENV{OPTS} = (((@ARGV // "") ne "") ? @ARGV : "\"default\"");
say join(' ', $ENV{OPTS});
