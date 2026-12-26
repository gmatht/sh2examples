#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): background
{
    system("sleep", "0.1");
};
# TODO(unsupported): builtin wait
say join(' ', "Background done");
say join(' ', "exit: " . (($? >> 8)));
# 2 construct(s) lowered to TODO markers
