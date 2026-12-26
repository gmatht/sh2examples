#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): redirect specs
if (do {
    system("test", $ENV{A}, "-ef", $ENV{B});
}) {
    say join(' ', "same file");
}
# 1 construct(s) lowered to TODO markers
