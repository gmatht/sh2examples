#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): set options
# TODO(unsupported): builtin export
system("test", "a", "=", "a");
printf("parsed OK\n", );
say join(' ', "done: " . (($? >> 8)));
# 2 construct(s) lowered to TODO markers
