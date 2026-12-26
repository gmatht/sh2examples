#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
sub exitScript {
    return "called exitScript";
}
# TODO(unsupported): call fnValue
say join(' ', 0);
say join(' ', "exit: " . (($? >> 8)));
# 1 construct(s) lowered to TODO markers
