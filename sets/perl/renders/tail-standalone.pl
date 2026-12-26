#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
$ENV{LAST_LINE} = qx{'tail' '-1' '/some/logfile'};
say join(' ', $ENV{LAST_LINE});
