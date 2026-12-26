#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $__sh2_tc0;

{
    $__sh2_tc0 = qx{'echo' 'foo'};
    if (($__sh2_tc0 != "")) {
        say join(' ', "yes");
    }
};
