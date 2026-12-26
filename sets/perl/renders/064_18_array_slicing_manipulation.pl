#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $first_half;
my $last_half;
my $middle;
my $numbers;
my @first_half;
my @last_half;
my @middle;
my @numbers;

(@numbers = ("1", "2", "3", "4", "5", "6", "7", "8", "9", "10"));
(@middle = (join(' ', substr($numbers, "3", "4"))));
(@first_half = (join(' ', substr($numbers, "0", "5"))));
(@last_half = (join(' ', substr($numbers, "5"))));
say join(' ', "Middle: " . join(' ', @middle));
say join(' ', "First half: " . join(' ', @first_half));
say join(' ', "Last half: " . join(' ', @last_half));
