#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $_CONF_;

if ((-f ($_CONF_))) {
    say join(' ', "exists");
}
