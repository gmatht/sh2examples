#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): set options
say join(' ', "== nocasematch ==");
# TODO(unsupported): shopt
1;
((("Foo") eq ("foo")) && ((system("echo", "ci-match")) == 0));
# 2 construct(s) lowered to TODO markers
