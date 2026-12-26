#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): capture body stmt
$ENV{DIR} = qx{};
say join(' ', $ENV{DIR});
# 1 construct(s) lowered to TODO markers
