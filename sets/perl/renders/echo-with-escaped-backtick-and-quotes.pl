#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "Invalid configuration `" . $ARGV[0] . "\\': more than four components");
exit "1";
