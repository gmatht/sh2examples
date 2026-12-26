#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): capture body stmt
$ENV{VERSION} = qx{};
say join(' ', $ENV{VERSION});
# 1 construct(s) lowered to TODO markers
