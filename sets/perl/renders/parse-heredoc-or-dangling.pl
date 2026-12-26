#!/usr/bin/env perl
use strict;
use warnings;
my $f;

$f = qx{'mktemp'};
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(my $__sv0, "<&", \*STDIN) or die;
        open(STDOUT, ">", $f) or die;
        my $__hs = "content\n";
        open(STDIN, "<", \$__hs) or die;
    system("cat");
        open(STDOUT, ">&", $__sv1);
        open(STDIN, "<&", $__sv0);
}
# TODO(unsupported): capture body stmt
printf("wrote %d bytes\n", qx{});
unlink "\$f";
# 1 construct(s) lowered to TODO markers
