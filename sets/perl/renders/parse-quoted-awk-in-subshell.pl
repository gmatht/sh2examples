#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): capture body stmt
$ENV{RESULT} = qx{};
say join(' ', join(' ', split(' ', $ENV{RESULT})));
# 1 construct(s) lowered to TODO markers
