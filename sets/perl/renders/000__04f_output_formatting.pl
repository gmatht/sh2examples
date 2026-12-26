#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $d;
my $tee_result;

say join(' ', "=== Output and Formatting Commands ===");
say join(' ', "Echo result: " . "Hello from backticks");
$d = qx{'mktemp' '-d'};
(((system("cd", $d)) == 0) || ((system("exit", "1")) == 0));
say join(' ', "Printf result: " . "Number: 42, String: test");
# TODO(unsupported): capture body stmt
$tee_result = qx{};
say join(' ', "Tee result: " . $tee_result);
unlink "\"test_tee.txt\"";
say join(' ', "=== Output and Formatting Commands Complete ===");
chdir("/") or die "cd: $!\n";
# TODO(unsupported): rm -r
unlink "\$d";
# 2 construct(s) lowered to TODO markers
