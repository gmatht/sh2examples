#!/usr/bin/env perl
use strict;
use warnings;
my $tmpf;

# TODO(unsupported): set options
$tmpf = qx{'mktemp' '/tmp/clobber_test.XXXXXX'};
# TODO(unsupported): redirect stmt
system(":");
# TODO(unsupported): capture body stmt
printf("clobber file exists=%s\n", qx{});
unlink "\$tmpf";
# 3 construct(s) lowered to TODO markers
