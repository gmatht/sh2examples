#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "/tmp/paste_a.txt") or die;
    say join(' ', "a");
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "/tmp/paste_b.txt") or die;
    say join(' ', "b");
        open(STDOUT, ">&", $__sv1);
}
system("paste", "/tmp/paste_a.txt", "/tmp/paste_b.txt");
unlink "\"/tmp/paste_a.txt\"", "\"/tmp/paste_b.txt\"";
say join(' ', "exit: " . (($? >> 8)));
