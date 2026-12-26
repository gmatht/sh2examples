#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
sub my_func {
    return "hello";
}
# TODO(unsupported): call fnValue
say join(' ', 0);
say join(' ', "done: " . (($? >> 8)));
# 1 construct(s) lowered to TODO markers
