#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $__sh2_tc0;
my $___sh2_tc0_;

{
    $__sh2_tc0 = qx{'echo' 'hello'};
    if ((($___sh2_tc0_) eq ("hello"))) {
        say join(' ', "match");
    }
};
