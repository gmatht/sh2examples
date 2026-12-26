#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
sub myfunc {
    return "hello";
}
# TODO(unsupported): call fnValue
say join(' ', 0);
say join(' ', "exit: " . (($? >> 8)));
# 1 construct(s) lowered to TODO markers
