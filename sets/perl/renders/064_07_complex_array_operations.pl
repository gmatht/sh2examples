#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $sorted;
my @sorted;
my %config;

$config{"\"user\""} = "admin";
$config{"\"host\""} = "localhost";
$config{"\"port\""} = "8080";
{
    $ENV{IFS} = "\n";
    # TODO(unsupported): capture body stmt
    (@sorted = (qx{}));
};
say join(' ', "Config: " . join(' ', @sorted));
# 1 construct(s) lowered to TODO markers
