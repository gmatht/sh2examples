#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $input;
my $sanitized;
my $uppercase;

$input = ((($ARGV[0] // "") ne "") ? $ARGV[0] : "default_value");
$sanitized = do { my $__t = $input; $__t =~ s{[^a-zA-Z0-9]}{_}g; $__t };
$uppercase = uc($sanitized);
say join(' ', "Input: '" . $input . "' -> Sanitized: '" . $sanitized . "' -> Uppercase: '" . $uppercase . "'");
