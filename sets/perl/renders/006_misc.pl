#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "== Subshell ==");
# TODO(unsupported): subshell
{
    say join(' ', "inside-subshell");
};
say join(' ', "== Simple pipeline ==");
# TODO(unsupported): pipeline stmt
say join(' ', "exit: " . (($? >> 8)));
# 2 construct(s) lowered to TODO markers
