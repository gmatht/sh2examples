#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $msg;

sub outer {
    # TODO(unsupported): local
    sub inner {
        say join(' ', $msg);
    }
    inner();
}
outer();
# 1 construct(s) lowered to TODO markers
