#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $a;

$a = "1";
say join(' ', join(' ', split(' ', $a)));
# TODO(unsupported): subshell
{
    $a = "2";
    say join(' ', join(' ', split(' ', $a)));
};
# TODO(unsupported): subshell
{
    say join(' ', join(' ', split(' ', $a)));
};
say join(' ', join(' ', split(' ', $a)));
# 2 construct(s) lowered to TODO markers
