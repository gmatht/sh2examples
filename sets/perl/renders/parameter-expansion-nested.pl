#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', join(' ', split(' ', ((($ENV{MOUNTPOINT} // "") ne "") ? $ENV{MOUNTPOINT} : "\${NAME}"))));
