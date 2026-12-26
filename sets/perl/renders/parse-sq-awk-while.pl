#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): capture body stmt
qx{'echo' 'test data' | };
say join(' ', "status: " . "ok");
# 1 construct(s) lowered to TODO markers
