#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $message;

say join(' ', "Testing complex string interpolation...");
$message = "Hello, " . ((($ENV{USER} // "") ne "") ? $ENV{USER} : "\$(whoami)") . "! Your home is " . ((($ENV{HOME} // "") ne "") ? $ENV{HOME} : "\$(echo ~)");
say join(' ', $message);
