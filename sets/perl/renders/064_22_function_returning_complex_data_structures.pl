#!/usr/bin/env perl
use strict;
use warnings;
my %info;

sub get_system_info {
    # TODO(unsupported): local
    $info{"\"os\""} = qx{'uname' '-s'};
    $info{"\"arch\""} = qx{'uname' '-m'};
    $info{"\"hostname\""} = qx{'hostname'};
    $info{"\"user\""} = $ENV{USER};
    # TODO(unsupported): capture body stmt
    qx{ | 'sort'};
}
get_system_info();
# 2 construct(s) lowered to TODO markers
