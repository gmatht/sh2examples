#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): background
{
    say join(' ', "start");
};
# TODO(unsupported): builtin wait
say join(' ', "done");
say join(' ', "exit: " . (($? >> 8)));
# 2 construct(s) lowered to TODO markers
