#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
# TODO(unsupported): capture body stmt
qx{'grep' '-v' '^#' '/etc/passwd' | 'cut' '-d' ':' '-f' '1,3' | 'sort' '-t' ':' '-k' '2' '-n' | };
say join(' ', "Pipeline completed");
say join(' ', "done: " . (($? >> 8)));
# 1 construct(s) lowered to TODO markers
