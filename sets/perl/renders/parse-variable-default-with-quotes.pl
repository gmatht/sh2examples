#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
say join(' ', ((($ENV{MYVAR} // "") ne "") ? $ENV{MYVAR} : "default value"));
