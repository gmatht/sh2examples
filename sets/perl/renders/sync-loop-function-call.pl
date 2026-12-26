#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $i;

{
    $i = "0";
    while (($i < 5)) {
        # TODO(unsupported): call fnValue
        say join(' ', 0);
        $i = ($i + 1);
    }
};
# 1 construct(s) lowered to TODO markers
