#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $formatted_date;
my $yes_result;

say join(' ', "=== System Utilities ===");
$formatted_date = qx{'date' '+%Y-%m-%d'};
say join(' ', "Formatted date: " . $formatted_date);
say join(' ', "Sleeping for " . "1" . " seconds...");
system("sleep", "1");
# TODO(unsupported): capture body stmt
$yes_result = qx{};
say join(' ', "Yes command result:");
say join(' ', $yes_result);
say join(' ', "=== System Utilities Complete ===");
# 1 construct(s) lowered to TODO markers
