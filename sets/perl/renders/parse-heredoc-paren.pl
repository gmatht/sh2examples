#!/usr/bin/env perl
use strict;
use warnings;
{
        open(my $__sv0, "<&", \*STDIN) or die;
        my $__hs = "\$1\n";
        open(STDIN, "<", \$__hs) or die;
    system("cat");
        open(STDIN, "<&", $__sv0);
}
$ENV{IFS} = "\n";
printf("%s=[%s]\n", "IFS", "\n");
