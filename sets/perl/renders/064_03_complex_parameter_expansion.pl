#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $name;

$name = "John Doe";
say join(' ', "Hello " . "John_Doe");
say join(' ', "Length: " . "8");
say join(' ', "First: " . join(' ', "John"));
say join(' ', "Last: " . join(' ', substr($name, " -3")));
