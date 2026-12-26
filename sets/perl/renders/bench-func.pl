#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
sub f {
    return "f-called";
}
# TODO(unsupported): call fnValue
say join(' ', 0);
# TODO(unsupported): call fnValue
say join(' ', 0);
# 2 construct(s) lowered to TODO markers
