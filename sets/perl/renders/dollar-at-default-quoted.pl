#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
$ENV{ARGS} = (((@ARGV // "") ne "") ? @ARGV : "\"default\"");
say join(' ', $ENV{ARGS});
