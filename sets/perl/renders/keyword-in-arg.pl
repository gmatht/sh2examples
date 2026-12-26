#!/usr/bin/env perl
use strict;
use warnings;
my $tmpf;

$tmpf = qx{'mktemp' '/tmp/dd_test.XXXXXX'};
{
        open(my $__sv2, ">&", \*STDERR) or die;
        open(STDERR, ">", "/dev/null") or die;
    system("dd", "if=/dev/zero", "of=" . $tmpf, "bs=1k", "count=1");
        open(STDERR, ">&", $__sv2);
}
# TODO(unsupported): capture body stmt
printf("dd output file size=%s\n", qx{});
unlink "\$tmpf";
# 1 construct(s) lowered to TODO markers
