#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): capture body stmt
qx{ | 'wc' '-l'};
say join(' ', "status: " . "ok");
# 1 construct(s) lowered to TODO markers
