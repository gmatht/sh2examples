#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "cmdsub=" . "sub-result");
# TODO(unsupported): subshell
{
    say join(' ', "group-run");
};
# 1 construct(s) lowered to TODO markers
