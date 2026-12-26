#!/usr/bin/env perl
use strict;
use warnings;
my $__sh2_tc0;
my $___sh2_tc0_;

{
    $__sh2_tc0 = qx{'apt-cache' 'search' '^libssl'};
    if ((!(($___sh2_tc0_) eq ""))) {
        system("exitScript", "1");
    }
};
printf("parsed OK\n", );
