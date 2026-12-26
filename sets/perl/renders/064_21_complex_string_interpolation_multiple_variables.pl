#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $message;

$message = "Hello " . ((($ENV{USER} // "") ne "") ? $ENV{USER} : "guest") . " from " . ((($ENV{HOSTNAME} // "") ne "") ? $ENV{HOSTNAME} : "localhost");
say join(' ', $message);
