#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): capture body stmt
$ENV{LIBSSL} = qx{};
say join(' ', $ENV{LIBSSL});
# 1 construct(s) lowered to TODO markers
