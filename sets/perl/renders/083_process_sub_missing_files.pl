#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "start");
# TODO(unsupported): redirect specs
# TODO(unsupported): redirect specs
(do {
    # TODO(unsupported): call and
    0;
} || ((system("true")) == 0));
say join(' ', "end");
say join(' ', "done: " . (($? >> 8)));
# 4 construct(s) lowered to TODO markers
