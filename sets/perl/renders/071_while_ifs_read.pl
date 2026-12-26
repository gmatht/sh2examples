#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
my $line;

{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "/tmp/while_test.txt") or die;
    say join(' ', "a");
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">>", "/tmp/while_test.txt") or die;
    say join(' ', "b");
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv0, "<&", \*STDIN) or die;
        open(STDIN, "<", "/tmp/while_test.txt") or die;
    while (system("read", "-r", "line")) {
        say join(' ', "Line: " . $line);
    }
        open(STDIN, "<&", $__sv0);
}
unlink "\"/tmp/while_test.txt\"";
