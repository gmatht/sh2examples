#!/usr/bin/env perl
use strict;
use warnings;
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "somefile") or die;
    system("");
        open(STDOUT, ">&", $__sv1);
}
# TODO(unsupported): capture body stmt
printf("standalone redirect file size=%s\n", qx{});
unlink "\"somefile\"";
# 1 construct(s) lowered to TODO markers
