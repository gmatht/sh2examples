#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
{
        open(my $__sv0, "<&", \*STDIN) or die;
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDIN, "<", "/usr/share/man/uk/man1/w.1.gz") or die;
        open(STDOUT, ">", "/tmp/w.1") or die;
    system("gunzip");
        open(STDIN, "<&", $__sv0);
        open(STDOUT, ">&", $__sv1);
}
say join(' ', "Decompressed man page");
say join(' ', "exit: " . (($? >> 8)));
