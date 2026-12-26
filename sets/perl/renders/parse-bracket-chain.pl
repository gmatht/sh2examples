#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
if (((!($ENV{VAR1} != "")) && (!($ENV{VAR2} != "")))) {
    say join(' ', "Both empty");
}
