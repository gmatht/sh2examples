#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $var;

$var = "hello";
if ((("source") eq ($var))) {
    say join(' ', "source matched");
}
# TODO(unsupported): builtin .
printf("%s=[%s]\n", "var", $var);
# 1 construct(s) lowered to TODO markers
