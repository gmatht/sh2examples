#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $var1;
my $var2;
my $var3;

sub test_locals {
    # TODO(unsupported): local
    # TODO(unsupported): local
    # TODO(unsupported): local
    say join(' ', "Var1: " . $var1);
    say join(' ', "Var2: " . $var2);
    say join(' ', "Var3: " . $var3);
}
test_locals("hello", "world");
# 3 construct(s) lowered to TODO markers
