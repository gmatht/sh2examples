#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): background
{
    # TODO(unsupported): subshell
    {
        system("sleep", "1");
        say join(' ', "Starting");
    };
};
# TODO(unsupported): background
{
    # TODO(unsupported): subshell
    {
        system("sleep", "2");
        say join(' ', "Processing");
    };
};
# TODO(unsupported): builtin wait
say join(' ', "All done");
say join(' ', "exit: " . (($? >> 8)));
# 5 construct(s) lowered to TODO markers
