#!/usr/bin/env perl
use strict;
use warnings;
{
        open(my $__sv0, "<&", \*STDIN) or die;
    # TODO(unsupported): capture body stmt
        my $__hs = qx{};
        open(STDIN, "<", \$__hs) or die;
    system("readarray", "-t", "files");
        open(STDIN, "<&", $__sv0);
}
# 1 construct(s) lowered to TODO markers
