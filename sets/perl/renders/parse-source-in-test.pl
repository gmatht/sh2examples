#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if ((-f ("/etc/config"))) {
    # TODO(unsupported): builtin .
    # TODO(unsupported): builtin source
}
say join(' ', "exit: " . (($? >> 8)));
# 2 construct(s) lowered to TODO markers
