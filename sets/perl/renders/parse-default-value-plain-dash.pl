#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
$ENV{MYVAR} = (defined($ENV{UMASK}) ? $ENV{UMASK} : "0640");
say join(' ', $ENV{MYVAR});
