#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "/tmp/out.txt") or die;
    system("cat", "-");
        open(STDOUT, ">&", $__sv1);
}
say join(' ', "exit: " . (($? >> 8)));
unlink "\"/tmp/out.txt\"";
