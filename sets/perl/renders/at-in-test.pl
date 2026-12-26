#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): shopt
1;
if ((("foo") eq ("\@(foo|bar)"))) {
    say join(' ', "matched");
}
printf("parsed OK\n", );
# 1 construct(s) lowered to TODO markers
