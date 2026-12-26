#!/usr/bin/env perl
use strict;
use warnings;
{
        open(my $__sv0, "<&", \*STDIN) or die;
        my $__hs = "hello world\nthis line is not terminated\n\necho \"done: \$?\"\n";
        open(STDIN, "<", \$__hs) or die;
    system("cat");
        open(STDIN, "<&", $__sv0);
}
