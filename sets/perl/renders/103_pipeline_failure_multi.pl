#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "Multi-stage:");
qx{'echo' 'hello world' | 'tr' ' ' '\\\\n' | 'sort' | 'head' '-2'};
say join(' ', "done");
