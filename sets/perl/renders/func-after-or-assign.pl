#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
(($ENV{VAR} != "") || ($ENV{VAR} = "default"));
sub my_func {
    return "hello " . $ENV{VAR};
}
# TODO(unsupported): call fnValue
say join(' ', 0);
# 1 construct(s) lowered to TODO markers
