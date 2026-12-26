#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): redirect specs
if (do {
    system("ps", "-C", "apt-get,apt,dpkg");
}) {
    say join(' ', "Package manager running");
}
say join(' ', "done: " . (($? >> 8)));
# 1 construct(s) lowered to TODO markers
