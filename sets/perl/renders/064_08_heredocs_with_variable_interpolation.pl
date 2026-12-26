#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
{
        open(my $__sv0, "<&", \*STDIN) or die;
        open(my $__sv1, ">&", \*STDOUT) or die;
        my $__hs = "User: \$USER\nHost: \${HOSTNAME:-localhost}\nPath: \$PWD\n";
        open(STDIN, "<", \$__hs) or die;
        open(STDOUT, ">", "config.txt") or die;
    system("cat");
        open(STDIN, "<&", $__sv0);
        open(STDOUT, ">&", $__sv1);
}
say join(' ', "Config file created");
