#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', "Sort test:");
qx{'printf' 'c\\\\nb\\\\na\\\\n' | 'sort'};
say join(' ', "---");
qx{'printf' '3\\\\n1\\\\n2\\\\n' | 'sort' '-n'};
say join(' ', "done");
