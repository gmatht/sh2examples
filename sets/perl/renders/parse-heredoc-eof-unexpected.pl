#!/usr/bin/env perl
use strict;
use warnings;
$ENV{VAR} = "hello";
$ENV{VAR2} = "world";
$? = 0;
{
        open(my $__sv0, "<&", \*STDIN) or die;
        my $__hs = "hello more world text\n";
        open(STDIN, "<", \$__hs) or die;
    system("cat");
        open(STDIN, "<&", $__sv0);
}
printf("%s=[%s]\n", "VAR", "hello");
printf("%s=[%s]\n", "VAR2", "world");
