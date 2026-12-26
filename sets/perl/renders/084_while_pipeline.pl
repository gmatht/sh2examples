#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">", "/tmp/084_test.txt") or die;
    say join(' ', "hello");
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv1, ">&", \*STDOUT) or die;
        open(STDOUT, ">>", "/tmp/084_test.txt") or die;
    say join(' ', "world");
        open(STDOUT, ">&", $__sv1);
}
{
        open(my $__sv0, "<&", \*STDIN) or die;
        open(STDIN, "<", "/tmp/084_test.txt") or die;
    while (system("read", "-r", "word")) {
        # TODO(unsupported): pipeline stmt
    }
        open(STDIN, "<&", $__sv0);
}
unlink "\"/tmp/084_test.txt\"";
# 1 construct(s) lowered to TODO markers
