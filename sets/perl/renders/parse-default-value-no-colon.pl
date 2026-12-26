#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
$ENV{UMASK} = (defined($ENV{UMASK}) ? $ENV{UMASK} : "0640");
say join(' ', $ENV{UMASK});
