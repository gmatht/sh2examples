#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): background
{
    # TODO(unsupported): subshell
    {
        system("sleep", "1");
        say join(' ', "a");
    };
};
say join(' ', "b");
say join(' ', "exit: " . (($? >> 8)));
# 2 construct(s) lowered to TODO markers
