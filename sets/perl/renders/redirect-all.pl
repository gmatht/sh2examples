#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): redirect specs
# TODO(unsupported): redirect specs
# TODO(unsupported): redirect specs
if ((!do {
    system("command", "-v", "nonexistent");
})) {
    say join(' ', "not found");
}
say join(' ', "exit: " . (($? >> 8)));
# 3 construct(s) lowered to TODO markers
