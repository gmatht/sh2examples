#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): redirect specs
if (do {
    system("aa-exec", "--help");
}) {
    say join(' ', "aa-exec works");
}
say join(' ', "exit: " . (($? >> 8)));
# 1 construct(s) lowered to TODO markers
